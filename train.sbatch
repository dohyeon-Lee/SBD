#!/usr/bin/env bash
#SBATCH --job-name=DP_train
#SBATCH --partition=asus_6000ada,suma_rtx4090,big_suma_rtx3090,base_suma_rtx3090,suma_a6000
#SBATCH --exclude=node19,node13,node18,node16,node08,node10,node21,node14,node04,node05,node31
#SBATCH --qos=big_qos
#SBATCH --gres=gpu:1
#SBATCH --cpus-per-task=8
#SBATCH --mem=32G
#SBATCH --time=24:00:00
# #SBATCH --array=0-37%38
#SBATCH --output=logs/%x_%A_%a.out
#SBATCH --error=logs/%x_%A_%a.err
set -euo pipefail
mkdir -p logs

cd /scratch/mdorazi/lerobot

source /scratch/mdorazi/.venv/bin/activate

echo "START JOB"
echo "Node: $SLURMD_NODENAME"
nvidia-smi

lerobot-train --config_path configs/train_dp_libero90.yaml