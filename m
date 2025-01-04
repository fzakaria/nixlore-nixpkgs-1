From: "apraga" <apraga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] multiqc: init at 1.25.1
Date: Sat, 04 Jan 2025 23:06:38 +0000
Message-ID: <364029.r2530800531@nixpkgs.nixlore.dev>
In-Reply-To: <364029@nixpkgs.nixlore.dev>
References: <364029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364029#pullrequestreview-2530800531
X-GitHub-Login: apraga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, tests fails to run : 
```bash
       last 25 log lines:
       >     custom_content | some_science: Found 1 sample (image)
       > ------------------------------ Captured log call -------------------------------
       > INFO     multiqc.core.file_search:file_search.py:56 Search path: /build/multiqc/test-data/data/custom_content
       > INFO     multiqc.core.file_search:file_search.py:56 Search path: /build/multiqc
       > INFO     multiqc.core.file_search:file_search.py:76 Only using modules: custom_content
       > ERROR    multiqc.report:report.py:365 Error: MultiQC is running in source code directory! /build/multiqc
       > WARNING  multiqc.report:report.py:366 Please see the docs for how to use MultiQC: https://docs.seqera.io/multiqc/#running-multiqc
       > WARNING  multiqc.modules.custom_content.custom_content:custom_content.py:238 Not able to parse custom data in box_single_sample_mqc.txt
       > WARNING  multiqc.modules.custom_content.custom_content:custom_content.py:238 Not able to parse custom data in linegraph_multiple_samples_mqc.txt
       > WARNING  multiqc.modules.custom_content.custom_content:custom_content.py:707 Inconsistent number of columns found in table_data_mqc.out! Skipping..
       > WARNING  multiqc.modules.custom_content.custom_content:custom_content.py:238 Not able to parse custom data in table_data_mqc.out
       > WARNING  multiqc.modules.custom_content.custom_content:custom_content.py:707 Inconsistent number of columns found in with_parent_id_table_mqc.txt! Skipping..
       > WARNING  multiqc.modules.custom_content.custom_content:custom_content.py:238 Not able to parse custom data in with_parent_id_table_mqc.txt
       > WARNING  multiqc.modules.custom_content.custom_content:custom_content.py:238 Not able to parse custom data in general_stats_txt_mqc.tsv
       > WARNING  multiqc.modules.custom_content.custom_content:custom_content.py:707 Inconsistent number of columns found in table_txt_mqc.txt! Skipping..
       > WARNING  multiqc.modules.custom_content.custom_content:custom_content.py:238 Not able to parse custom data in table_txt_mqc.txt
       > WARNING  multiqc.modules.custom_content.custom_content:custom_content.py:537 Image plot type found with more than one dataset in Test-Mire2
       > INFO     multiqc.modules.custom_content.custom_content:custom_content.py:351 Test-Mire2: Found 1 sample (image)
       > WARNING  multiqc.modules.custom_content.custom_content:custom_content.py:537 Image plot type found with more than one dataset in dupRadar_plot
       > INFO     multiqc.modules.custom_content.custom_content:custom_content.py:351 dupRadar_plot: Found 1 sample (image)
       > WARNING  multiqc.modules.custom_content.custom_content:custom_content.py:537 Image plot type found with more than one dataset in some_science
       > INFO     multiqc.modules.custom_content.custom_content:custom_content.py:351 some_science: Found 1 sample (image)
       > =========================== short test summary info ============================
       > FAILED tests/test_custom_content.py::test_on_all_example_files - pydantic_core._pydantic_core.ValidationError: 9 validation errors for InputRow
```
