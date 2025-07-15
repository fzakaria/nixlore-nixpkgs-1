From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lixPackageSets.git: 2.94.0-pre-20250704_362bfd827f52 -> 2.94.0-pre-20250711_ae00b1298353
Date: Tue, 15 Jul 2025 11:50:26 +0000
Message-ID: <424775.c3073300674@nixpkgs.nixlore.dev>
In-Reply-To: <424775@nixpkgs.nixlore.dev>
References: <424775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424775#issuecomment-3073300674
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
lix>  61/143 lix:installcheck / functional-build-remote-input-addressed                  FAIL             0.39s   exit status 1
lix> >>> MSAN_OPTIONS=halt_on_error=1:abort_on_error=1:print_summary=1:print_stacktrace=1 MESON_BUILD_ROOT=/build/source/build MESON_TEST_ITERATION=1 ASAN_OPTIONS=halt_on_error=1:abort_on_error=1:print_summary=1 MALLOC_PERTURB_=26 UBSAN_OPTIONS=halt_on_error=1:abort_on_error=1:print_summary=1:print_stacktrace=1 /nix/store/v6dgmqqjislllg24r9i37bgwswx7yjzh-python3-3.13.5-env/bin/python3 /build/source/meson/run-test.py build-remote-input-addressed.sh
lix>  71/143 lix:installcheck / functional-build-remote-content-addressed-fixed          FAIL             0.41s   exit status 1
lix> >>> MSAN_OPTIONS=halt_on_error=1:abort_on_error=1:print_summary=1:print_stacktrace=1 MALLOC_PERTURB_=64 MESON_BUILD_ROOT=/build/source/build MESON_TEST_ITERATION=1 ASAN_OPTIONS=halt_on_error=1:abort_on_error=1:print_summary=1 UBSAN_OPTIONS=halt_on_error=1:abort_on_error=1:print_summary=1:print_stacktrace=1 /nix/store/v6dgmqqjislllg24r9i37bgwswx7yjzh-python3-3.13.5-env/bin/python3 /build/source/meson/run-test.py build-remote-content-addressed-fixed.sh
lix> 
lix>  72/143 lix:installcheck / functional-build-remote-trustless-should-pass-0          FAIL             0.41s   exit status 1
lix> >>> MSAN_OPTIONS=halt_on_error=1:abort_on_error=1:print_summary=1:print_stacktrace=1 MESON_BUILD_ROOT=/build/source/build MESON_TEST_ITERATION=1 MALLOC_PERTURB_=1 ASAN_OPTIONS=halt_on_error=1:abort_on_error=1:print_summary=1 UBSAN_OPTIONS=halt_on_error=1:abort_on_error=1:print_summary=1:print_stacktrace=1 /nix/store/v6dgmqqjislllg24r9i37bgwswx7yjzh-python3-3.13.5-env/bin/python3 /build/source/meson/run-test.py build-remote-trustless-should-pass-0.sh
lix> 
lix>  73/143 lix:installcheck / functional-build-remote-trustless-should-pass-1          FAIL             0.39s   exit status 1
lix> >>> MSAN_OPTIONS=halt_on_error=1:abort_on_error=1:print_summary=1:print_stacktrace=1 MESON_BUILD_ROOT=/build/source/build MESON_TEST_ITERATION=1 MALLOC_PERTURB_=118 ASAN_OPTIONS=halt_on_error=1:abort_on_error=1:print_summary=1 UBSAN_OPTIONS=halt_on_error=1:abort_on_error=1:print_summary=1:print_stacktrace=1 /nix/store/v6dgmqqjislllg24r9i37bgwswx7yjzh-python3-3.13.5-env/bin/python3 /build/source/meson/run-test.py build-remote-trustless-should-pass-1.sh
lix> 
lix>  74/143 lix:installcheck / functional-build-remote-trustless-should-pass-2          FAIL             0.43s   exit status 1
lix> >>> MSAN_OPTIONS=halt_on_error=1:abort_on_error=1:print_summary=1:print_stacktrace=1 MESON_BUILD_ROOT=/build/source/build MESON_TEST_ITERATION=1 ASAN_OPTIONS=halt_on_error=1:abort_on_error=1:print_summary=1 MALLOC_PERTURB_=158 UBSAN_OPTIONS=halt_on_error=1:abort_on_error=1:print_summary=1:print_stacktrace=1 /nix/store/v6dgmqqjislllg24r9i37bgwswx7yjzh-python3-3.13.5-env/bin/python3 /build/source/meson/run-test.py build-remote-trustless-should-pass-2.sh
lix> 
lix>  75/143 lix:installcheck / functional-check-reqs                                    OK               1.74s
lix>  76/143 lix:installcheck / functional-build-remote-trustless-should-fail-0          FAIL             0.33s   exit status 100
lix> >>> MSAN_OPTIONS=halt_on_error=1:abort_on_error=1:print_summary=1:print_stacktrace=1 MALLOC_PERTURB_=163 MESON_BUILD_ROOT=/build/source/build MESON_TEST_ITERATION=1 ASAN_OPTIONS=halt_on_error=1:abort_on_error=1:print_summary=1 UBSAN_OPTIONS=halt_on_error=1:abort_on_error=1:print_summary=1:print_stacktrace=1 /nix/store/v6dgmqqjislllg24r9i37bgwswx7yjzh-python3-3.13.5-env/bin/python3 /build/source/meson/run-test.py build-remote-trustless-should-fail-0.sh
lix> 
lix>  77/143 lix:installcheck / functional-build-remote-trustless-should-pass-3          FAIL             0.39s   exit status 1
lix> >>> MSAN_OPTIONS=halt_on_error=1:abort_on_error=1:print_summary=1:print_stacktrace=1 MESON_BUILD_ROOT=/build/source/build MESON_TEST_ITERATION=1 ASAN_OPTIONS=halt_on_error=1:abort_on_error=1:print_summary=1 MALLOC_PERTURB_=99 UBSAN_OPTIONS=halt_on_error=1:abort_on_error=1:print_summary=1:print_stacktrace=1 /nix/store/v6dgmqqjislllg24r9i37bgwswx7yjzh-python3-3.13.5-env/bin/python3 /build/source/meson/run-test.py build-remote-trustless-should-pass-3.sh
lix> 
lix>  92/143 lix:installcheck / functional-supplementary-groups                          FAIL             0.16s   exit status 1
lix> >>> MSAN_OPTIONS=halt_on_error=1:abort_on_error=1:print_summary=1:print_stacktrace=1 MESON_BUILD_ROOT=/build/source/build MESON_TEST_ITERATION=1 ASAN_OPTIONS=halt_on_error=1:abort_on_error=1:print_summary=1 MALLOC_PERTURB_=141 UBSAN_OPTIONS=halt_on_error=1:abort_on_error=1:print_summary=1:print_stacktrace=1 /nix/store/v6dgmqqjislllg24r9i37bgwswx7yjzh-python3-3.13.5-env/bin/python3 /build/source/meson/run-test.py supplementary-groups.sh
lix> 
lix>  93/143 lix:installcheck / functional-linux-sandbox                                 FAIL             0.31s   exit status 1
lix> >>> MALLOC_PERTURB_=82 MSAN_OPTIONS=halt_on_error=1:abort_on_error=1:print_summary=1:print_stacktrace=1 MESON_BUILD_ROOT=/build/source/build MESON_TEST_ITERATION=1 ASAN_OPTIONS=halt_on_error=1:abort_on_error=1:print_summary=1 UBSAN_OPTIONS=halt_on_error=1:abort_on_error=1:print_summary=1:print_stacktrace=1 /nix/store/v6dgmqqjislllg24r9i37bgwswx7yjzh-python3-3.13.5-env/bin/python3 /build/source/meson/run-test.py linux-sandbox.sh
lix> 
lix>  98/143 lix:installcheck / functional-shell                                         FAIL             0.71s   exit status 1
lix> >>> MSAN_OPTIONS=halt_on_error=1:abort_on_error=1:print_summary=1:print_stacktrace=1 MESON_BUILD_ROOT=/build/source/build MESON_TEST_ITERATION=1 ASAN_OPTIONS=halt_on_error=1:abort_on_error=1:print_summary=1 MALLOC_PERTURB_=194 UBSAN_OPTIONS=halt_on_error=1:abort_on_error=1:print_summary=1:print_stacktrace=1 /nix/store/v6dgmqqjislllg24r9i37bgwswx7yjzh-python3-3.13.5-env/bin/python3 /build/source/meson/run-test.py shell.sh
lix> 
lix> 131/143 lix:installcheck / functional-nested-sandboxing                             FAIL             0.29s   exit status 1
lix> >>> MSAN_OPTIONS=halt_on_error=1:abort_on_error=1:print_summary=1:print_stacktrace=1 MESON_BUILD_ROOT=/build/source/build MESON_TEST_ITERATION=1 ASAN_OPTIONS=halt_on_error=1:abort_on_error=1:print_summary=1 UBSAN_OPTIONS=halt_on_error=1:abort_on_error=1:print_summary=1:print_stacktrace=1 MALLOC_PERTURB_=29 /nix/store/v6dgmqqjislllg24r9i37bgwswx7yjzh-python3-3.13.5-env/bin/python3 /build/source/meson/run-test.py nested-sandboxing.sh
lix> 
```
