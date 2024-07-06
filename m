From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sub-batch: 1.0.1 -> 2.0.0
Date: Sat, 06 Jul 2024 11:41:07 +0000
Message-ID: <277325.r2161520039@nixpkgs.nixlore.dev>
In-Reply-To: <277325@nixpkgs.nixlore.dev>
References: <277325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277325#pullrequestreview-2161520039
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build fails with

```
error: builder for '/nix/store/f1f2fqyqa4k312fmzb9r91ikkvf0l2zp-sub-batch-2.0.0.drv' failed with exit code 101;
       last 25 log lines:
       > test can_rename_subs_with_reverse_number_scan ... ok
       > test can_change_timings_of_sub_files ... ok
       > test preserves_secondary_extension_when_renaming ... ok
       > test rename_does_not_happen_when_filter_is_not_matching ... ok
       > test timings_do_not_change_when_filter_is_not_matching ... ok
       > test can_show_confirm_without_panicking ... FAILED
       > test can_run_alass_on_sub_file ... ok
       >
       > failures:
       >
       > ---- can_show_confirm_without_panicking stdout ----
       > process: "./tests/dummy"
       >   copy: "./tests/dummy/sample-video-01.srt" -> "/build/.tmpVS3pIa/sample-video-01.srt"
       >   copy: "./tests/dummy/sample-video-01.mp4" -> "/build/.tmpVS3pIa/sample-video-01.mp4"
       > thread 'can_show_confirm_without_panicking' panicked at tests/cli_test.rs:250:5:
       > command panicked
       > note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
       >
       >
       > failures:
       >     can_show_confirm_without_panicking
       >
       > test result: FAILED. 9 passed; 1 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.24s
       >
       > error: test failed, to rerun pass `--test cli_test`
       For full logs, run 'nix log /nix/store/f1f2fqyqa4k312fmzb9r91ikkvf0l2zp-sub-batch-2.0.0.drv'.
```

Could you check?
