// https://amplicon-docs.qiime2.org/en/latest/explanations/getting-started.html


/*
wget -O 'sample-metadata.tsv' \
  'https://amplicon-docs.qiime2.org/en/latest/data/getting-started/sample-metadata.tsv'

qiime metadata tabulate \
  --m-input-file sample-metadata.tsv \
  --o-visualization sample-metadata-viz.qzv
*/


params.download = "${projectDir}/downloads"
params.out = "${projectDir}/output"

process download {
	storeDir params.download
	output:
		path "sample-metadata.tsv"
    script:
        //
	    """
            wget -O "sample-metadata.tsv" "https://amplicon-docs.qiime2.org/en/latest/data/getting-started/sample-metadata.tsv"
	    """
}




process qiime2MeDaTa {
	publishDir params.out, mode: 'copy', overwrite: true
	container "quay.io/h3abionet_org/qiime2"
    input:
        path tsv
	output:
		path "sample-metadata-viz.qzv"
    script:
        //
	    """
            qiime metadata tabulate --m-input-file ${tsv} --o-visualization sample-metadata-viz.qzv
	    """
}

workflow {
    download | qiime2MeDaTa
}