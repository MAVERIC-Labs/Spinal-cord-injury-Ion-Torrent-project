library(glmnet)
library(Rcpp)
library(optparse)
#source("https://bioconductor.org/biocLite.R")
#biocLite("qvalue")
#install.packages("/fs/project/PAS1117/bioinformatic_tools/VirFinder_1.1.tar.gz", repos=NULL, type="source")
library(VirFinder)
library(stringr)
options(max.print=1000000000)

setwd("/fs/project/PAS1117/SCI/03_gt1.5KB_scaffolds/")


#Using specific command line arguments to pass file names into virfinder
args <- commandArgs(FALSE)
cmd_arg <- toString(str_replace(args[7],"-",""))
cmd_arg2 <- toString(str_replace(cmd_arg,"_scaffolds_renamed_gt1.5kb.fasta",""))
out_name <- toString(paste("/fs/project/PAS1117/SCI/04_VirFinder_Results/",cmd_arg2,".txt", sep=""))
print(out_name)
capture.output(predResult <- VF.pred(cmd_arg),file=out_name)

#predResult[order(predResult$pvalue),]

predResult$qvalue <- VF.qvalue(predResult$pvalue)

out_name <- toString(paste("/fs/project/PAS1117/SCI/04_VirFinder_Results/",cmd_arg2,"_qvalue.txt",sep=""))

capture.output(predResult[order(predResult$qvalue),], file=out_name)
