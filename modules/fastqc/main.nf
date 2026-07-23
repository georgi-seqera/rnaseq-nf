
process FASTQC {
    tag "${id}"
    conda 'bioconda::fastqc=0.12.1'

    input:
    tuple val(id), path(fastq_1), path(fastq_2)

    output:
    tuple val(id), path("fastqc_${id}_logs")

    script:
    """
    echo "Sender: LSF System <lsfadmin@lsfhost>"                                                                                                                                
    echo "Job <nf-reproLog_(1)> was submitted from host <lsfhost> by user <seqera> in cluster <mycluster>"                                                                      
    echo "before <angle> after"                                                                                                                                                 
    echo "PLAIN line with no brackets renders fine"    
    fastqc.sh "${id}" "${fastq_1} ${fastq_2}"
    """
}
