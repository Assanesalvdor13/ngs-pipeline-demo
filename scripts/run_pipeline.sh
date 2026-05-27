#!/bin/bash

# NGS Pipeline Demo - Phylogenomics
# This script simulates the main steps of a phylogenomic analysis pipeline

echo "=== NGS Pipeline Demo ==="
echo "Step 1: Quality control with FastQC"
echo "fastqc raw_reads.fastq.gz -o qc_reports/"

echo ""
echo "Step 2: Trimming with Trimmomatic"
echo "trimmomatic PE reads_R1.fastq.gz reads_R2.fastq.gz -baseout trimmed/reads.fq.gz"

echo ""
echo "Step 3: De novo assembly with MEGAHIT"
echo "megahit -1 trimmed_R1.fq.gz -2 trimmed_R2.fq.gz -o assembly/"

echo ""
echo "Step 4: Locus extraction with BLAST"
echo "blastn -query loci.fasta -db assembly/contigs.fa -out blast_results.txt"

echo ""
echo "Step 5: Multiple sequence alignment with MAFFT"
echo "mafft --auto sequences.fasta > aligned.fasta"

echo ""
echo "Step 6: Phylogenetic inference with RAxML-NG"
echo "raxml-ng --msa aligned.fasta --model GTR+G --threads 4 --prefix raxml_output"

echo ""
echo "Step 7: Species tree reconstruction with ASTRAL"
echo "java -jar astral.jar -i gene_trees.tre -o species_tree.tre"

echo ""
echo "=== Pipeline completed (simulation) ==="
