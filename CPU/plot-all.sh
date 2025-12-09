#!/usr/bin/env bash

files=(
baseline_op.c
tuned_variant00_op.c
tuned_variant000_index_set_split.c
tuned_variant01_op.c
tuned_variant02_op.c
tuned_variant03_op_block_mc.c
tuned_variant04_op_block_nr.c
tuned_variant05_op_block_mr.c
tuned_variant05_op_block_micro_kernel.c
tuned_variant06_op_pack_dlt_B.c
tuned_variant07_op_pack_dlt_A.c
tuned_variant08_op_zero_pack_remove_k_fringe.c
tuned_variant09_op_minimize_m_fringe.c
tuned_variant10_op_minimize_n_fringe.c
tuned_variant11_op_minimize_kc_zerowork.c
tuned_variant12_op_kunroll_with_overrun_for_ilp.c
tuned_variant13_op_mr_ilp.c
tuned_variant14_op_nr_ilp.c
tuned_variant15_op_presimd_data_dist_elem.c
tuned_variant16_op_presimd_data_dist_elem_cleaner.c
tuned_variant17_op_pseudo_simd.c
tuned_variant18_op_avx2_simd.c
tuned_variant19_op_data_dist_1d_sharedmem.c
tuned_variant20_op_2d_sharedmem.c
)


make cleanall
make run-bench-local
make venv
source venv/bin/activate

for fname in "${files[@]}"; do
    f="./Obj-00-GOTO_BLIS_ALGO/${fname}.run_bench.x.timing.csv"

    if [[ -n "$prev" ]]; then
        file_name1=$(basename "$prev")
        file_name2=$(basename "$f")

        file_name_with_ext1="${file_name1%%.c*}"
        file_name_with_ext2="${file_name2%%.c*}"

        plot_title="${file_name_with_ext1} vs ${file_name_with_ext2}"

        echo "$prev"

        python3 plotter_multi.py "$plot_title" "$plot_title.png" "$prev" "$f"
    fi

    prev="$f"
done


./plotter_multi.py "tuned_variant_02 vs tuned_variant 03" "t2vt3.png" ./Obj-00-GOTO_BLIS_ALGO/tuned_variant02_op.c.run_bench.x.timing.csv ./Obj-00-GOTO_BLIS_ALGO/tuned_variant03_op_block_mc.c.run_bench.x.timing.csv
