
process FASTQC {
    tag "${id}"
    conda 'bioconda::fastqc=0.12.1'

    input:
    tuple val(id), path(fastq_1), path(fastq_2)

    output:
    tuple val(id), path("fastqc_${id}_logs")

    script:
    """
    fastqc.sh "${id}" "${fastq_1} ${fastq_2}"

    # Long-running task for workload identity tests: until long_task_seconds have passed, write a
    # heartbeat file and list the parent work directory every long_task_interval seconds, so storage
    # is reached with whatever credentials the task holds at that time. 0 (the default) skips it.
    end=\$(( SECONDS + ${params.long_task_seconds} ))
    n=0
    while (( SECONDS < end )); do
        n=\$(( n + 1 ))
        date -u +%Y-%m-%dT%H:%M:%SZ > heartbeat_\${n}.txt
        ls "\$(dirname "\$PWD")" > /dev/null
        echo "heartbeat \${n} at \$(cat heartbeat_\${n}.txt)"
        sleep ${params.long_task_interval}
    done
    """
}
