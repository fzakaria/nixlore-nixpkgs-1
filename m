From: "Tert0" <Tert0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libreoffice-collabora: move disabled test from generic to fresh,still patch file
Date: Sun, 23 Feb 2025 19:53:35 +0000
Message-ID: <384586.c2677083252@nixpkgs.nixlore.dev>
In-Reply-To: <384586@nixpkgs.nixlore.dev>
References: <384586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384586#issuecomment-2677083252
X-GitHub-Login: Tert0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have started the build with `nixpkgs-review` and this are errors i got (build is not finished at all):
```
error: builder for '/nix/store/kgxc1q4nz6mgk2s93n9krxcy44njw3lj-libreoffice-24.8.4.2.drv' failed with exit code 1;
       last 25 log lines:
       > patching file desktop/qa/desktop_lib/test_desktop_lib.cxx
       > patching file svgio/qa/cppunit/data/tdf160386.svg
       > patching file sw/qa/core/accessibilitycheck/AccessibilityCheckTest.cxx
       > patching file sw/qa/core/text/text.cxx
       > patching file sw/qa/extras/htmlimport/htmlimport.cxx
       > patching file sw/qa/extras/layout/layout3.cxx
       > patching file sw/qa/extras/odfimport/odfimport.cxx
       > patching file sw/qa/extras/tiledrendering/tiledrendering.cxx
       > patching file sw/qa/extras/uiwriter/uiwriter5.cxx
       > applying patch /nix/store/ydd80a8r13gxcy9a6ws6m0sakv0w1hlw-skip-broken-tests-still.patch
       > patching file sc/qa/extras/vba-macro-test.cxx
       > patching file sc/qa/unit/tiledrendering/tiledrendering.cxx
       > Hunk #2 succeeded at 3213 with fuzz 2.
       > patching file sc/qa/unit/ucalc_formula.cxx
       > patching file sw/qa/extras/layout/layout3.cxx
       > Hunk #1 succeeded at 3642 (offset 2 lines).
       > Hunk #2 succeeded at 3657 (offset 2 lines).
       > Hunk #3 succeeded at 3672 (offset -1 lines).
       > Hunk #4 succeeded at 3689 (offset 2 lines).
       > Hunk #5 succeeded at 3728 (offset 2 lines).
       > Hunk #6 succeeded at 3743 (offset 2 lines).
       > patching file sw/qa/extras/tiledrendering/tiledrendering.cxx
       > Hunk #5 FAILED at 3415.
       > Hunk #6 FAILED at 1719.
       > 2 out of 6 hunks FAILED -- saving rejects to file sw/qa/extras/tiledrendering/tiledrendering.cxx.rej
       For full logs, run 'nix log /nix/store/kgxc1q4nz6mgk2s93n9krxcy44njw3lj-libreoffice-24.8.4.2.drv'.
error: 1 dependencies of derivation '/nix/store/3xn9m17ch3qyk2nvi8b3vkijvy2qd988-libreoffice-24.8.4.2-wrapped.drv' failed to build
error: 1 dependencies of derivation '/nix/store/hdfdl6znfzi8abfnarwzs5ph5pa8ay10-lomiri-docviewer-app-3.1.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/40mafj1qlg2jrcqgnl82v81xnamm0ly0-unoconv-0.9.0.drv' failed to build
error: 2 dependencies of derivation '/nix/store/a34m1gp8wqz6zn3ichm0qq5x967c5a5n-gotenberg-8.9.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/k83clrdkjcz2ka3vvsh4gaqhvsjadmiq-python3.12-paperwork-backend-2.2.5.drv' failed to build
error: 1 dependencies of derivation '/nix/store/lg8ba95icaa1p4v61yr7hfg85ahhcnhn-python3.13-paperwork-backend-2.2.5.drv' failed to build
error: 1 dependencies of derivation '/nix/store/j8qi0ckb8gkb2jb5hjnb09vvfmwxy7hy-python3.12-paperwork-shell-2.2.5.drv' failed to build
error: 1 dependencies of derivation '/nix/store/n5mzks9l496qxbqqkfxnkyg22m0ji1lc-python3.13-paperwork-shell-2.2.5.drv' failed to build
error: 2 dependencies of derivation '/nix/store/1kc291jyf4wapzmhbd8jvqabqray0rsw-paperwork-2.2.5.drv' failed to build
error: builder for '/nix/store/w2cmi0ar4nvzrbnw6z5zh74ss7cv13xw-libreoffice-24.8.4.2.drv' failed with exit code 1;
       last 25 log lines:
       > patching file desktop/qa/desktop_lib/test_desktop_lib.cxx
       > patching file svgio/qa/cppunit/data/tdf160386.svg
       > patching file sw/qa/core/accessibilitycheck/AccessibilityCheckTest.cxx
       > patching file sw/qa/core/text/text.cxx
       > patching file sw/qa/extras/htmlimport/htmlimport.cxx
       > patching file sw/qa/extras/layout/layout3.cxx
       > patching file sw/qa/extras/odfimport/odfimport.cxx
       > patching file sw/qa/extras/tiledrendering/tiledrendering.cxx
       > patching file sw/qa/extras/uiwriter/uiwriter5.cxx
       > applying patch /nix/store/ydd80a8r13gxcy9a6ws6m0sakv0w1hlw-skip-broken-tests-still.patch
       > patching file sc/qa/extras/vba-macro-test.cxx
       > patching file sc/qa/unit/tiledrendering/tiledrendering.cxx
       > Hunk #2 succeeded at 3213 with fuzz 2.
       > patching file sc/qa/unit/ucalc_formula.cxx
       > patching file sw/qa/extras/layout/layout3.cxx
       > Hunk #1 succeeded at 3642 (offset 2 lines).
       > Hunk #2 succeeded at 3657 (offset 2 lines).
       > Hunk #3 succeeded at 3672 (offset -1 lines).
       > Hunk #4 succeeded at 3689 (offset 2 lines).
       > Hunk #5 succeeded at 3728 (offset 2 lines).
       > Hunk #6 succeeded at 3743 (offset 2 lines).
       > patching file sw/qa/extras/tiledrendering/tiledrendering.cxx
       > Hunk #5 FAILED at 3415.
       > Hunk #6 FAILED at 1719.
       > 2 out of 6 hunks FAILED -- saving rejects to file sw/qa/extras/tiledrendering/tiledrendering.cxx.rej
       For full logs, run 'nix log /nix/store/w2cmi0ar4nvzrbnw6z5zh74ss7cv13xw-libreoffice-24.8.4.2.drv'.
error: 1 dependencies of derivation '/nix/store/p97hh861pn47nara6a7wsc0b718g0va4-libreoffice-24.8.4.2-wrapped.drv' failed to build
error: builder for '/nix/store/nx85ncf7rawxgpybf632lnbd1cghfy4p-libreoffice-24.8.4.2.drv' failed with exit code 1;
       last 25 log lines:
       > patching file desktop/qa/desktop_lib/test_desktop_lib.cxx
       > patching file svgio/qa/cppunit/data/tdf160386.svg
       > patching file sw/qa/core/accessibilitycheck/AccessibilityCheckTest.cxx
       > patching file sw/qa/core/text/text.cxx
       > patching file sw/qa/extras/htmlimport/htmlimport.cxx
       > patching file sw/qa/extras/layout/layout3.cxx
       > patching file sw/qa/extras/odfimport/odfimport.cxx
       > patching file sw/qa/extras/tiledrendering/tiledrendering.cxx
       > patching file sw/qa/extras/uiwriter/uiwriter5.cxx
       > applying patch /nix/store/ydd80a8r13gxcy9a6ws6m0sakv0w1hlw-skip-broken-tests-still.patch
       > patching file sc/qa/extras/vba-macro-test.cxx
       > patching file sc/qa/unit/tiledrendering/tiledrendering.cxx
       > Hunk #2 succeeded at 3213 with fuzz 2.
       > patching file sc/qa/unit/ucalc_formula.cxx
       > patching file sw/qa/extras/layout/layout3.cxx
       > Hunk #1 succeeded at 3642 (offset 2 lines).
       > Hunk #2 succeeded at 3657 (offset 2 lines).
       > Hunk #3 succeeded at 3672 (offset -1 lines).
       > Hunk #4 succeeded at 3689 (offset 2 lines).
       > Hunk #5 succeeded at 3728 (offset 2 lines).
       > Hunk #6 succeeded at 3743 (offset 2 lines).
       > patching file sw/qa/extras/tiledrendering/tiledrendering.cxx
       > Hunk #5 FAILED at 3415.
       > Hunk #6 FAILED at 1719.
       > 2 out of 6 hunks FAILED -- saving rejects to file sw/qa/extras/tiledrendering/tiledrendering.cxx.rej
       For full logs, run 'nix log /nix/store/nx85ncf7rawxgpybf632lnbd1cghfy4p-libreoffice-24.8.4.2.drv'.
error: 1 dependencies of derivation '/nix/store/w0pz13fsjy26and5zj3mhyrpgw51lz45-libreoffice-24.8.4.2-wrapped.drv' failed to build
error: builder for '/nix/store/r804mcgyfw1zvjnxx5c4zyz66s0a56pf-libreoffice-24.04.5-4.drv' failed with exit code 2;
       last 25 log lines:
       > [ECH] CustomTarget/postprocess/registry/Langpack-tr.list
       > [ECH] CustomTarget/postprocess/registry/Langpack-uk.list
       > [ECH] CustomTarget/postprocess/registry/Langpack-zh-CN.list
       > [ECH] CustomTarget/postprocess/registry/Langpack-zh-TW.list
       > [XCU] officecfg/registry/data/org/openoffice/Office/ReportDesign.xcu
       > [ECH] CustomTarget/instsetoo_native/setup/fundamentalrc
       > [ECH] CustomTarget/instsetoo_native/setup/lounorc
       > [GPF] CustomTarget/filter/source/svg/tokens.gperf
       > [PY ] CustomTarget/filter/source/svg/svgscript.hxx
       > [ECH] CustomTarget/i18npool/collator/lrl_include.hxx
       > [BRK] CustomTarget/i18npool/breakiterator/count_word.brk
       > [BRK] CustomTarget/i18npool/breakiterator/dict_word_he.brk
       > [BRK] CustomTarget/i18npool/breakiterator/dict_word_hu.brk
       > [BRK] CustomTarget/i18npool/breakiterator/dict_word_nodash.brk
       > [BRK] CustomTarget/i18npool/breakiterator/dict_word_prepostdash.brk
       > [BRK] CustomTarget/i18npool/breakiterator/dict_word.brk
       > [BRK] CustomTarget/i18npool/breakiterator/edit_word_he.brk
       > [BRK] CustomTarget/i18npool/breakiterator/edit_word_hu.brk
       > [BRK] CustomTarget/i18npool/breakiterator/edit_word.brk
       > [BRK] CustomTarget/i18npool/breakiterator/line.brk
       > [BRK] CustomTarget/i18npool/breakiterator/sent.brk
       > createRuleBasedBreakIterator: ICU Error "U_BRK_RULE_EMPTY_SET"  at line 109, column 1
       > make[1]: *** [/build/core/i18npool/CustomTarget_breakiterator.mk:92: /build/core/workdir/CustomTarget/i18npool/breakiterator/sent.brk] Error 11
       > make[1]: *** Waiting for unfinished jobs....
       > make: *** [Makefile:289: build] Error 2
       For full logs, run 'nix log /nix/store/r804mcgyfw1zvjnxx5c4zyz66s0a56pf-libreoffice-24.04.5-4.drv'.
error: 1 dependencies of derivation '/nix/store/8vg1ykfmz45ami4mwlipll48prfaf63q-collabora-online-24.04.6-1.drv' failed to build
```
