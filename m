From: "jzbor" <jzbor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: libreoffice-fresh
Date: Thu, 13 Feb 2025 21:48:33 +0000
Message-ID: <381869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/381869
X-GitHub-Login: jzbor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Steps to reproduce
```console
$ hydra-check -a aarch64-linux libreoffice-fresh
Build Status for nixpkgs.libreoffice-fresh.aarch64-linux on jobset nixos/trunk-combined
https://hydra.nixos.org/job/nixos/trunk-combined/nixpkgs.libreoffice-fresh.aarch64-linux
✖ (Dependency failed)  libreoffice-25.2.0.3-wrapped  2025-02-13  https://hydra.nixos.org/build/289442817
✖ (Dependency failed)  libreoffice-24.8.3.2-wrapped  2025-02-11  https://hydra.nixos.org/build/288764403
✖ (Dependency failed)  libreoffice-24.8.3.2-wrapped  2025-02-07  https://hydra.nixos.org/build/287766358
⏹ (Cancelled)          libreoffice-24.8.3.2-wrapped  2025-02-06  https://hydra.nixos.org/build/287688053
✖ (Dependency failed)  libreoffice-24.8.3.2-wrapped  2025-01-20  https://hydra.nixos.org/build/286068346
⏹ (Cancelled)          libreoffice-24.8.3.2-wrapped  2025-01-20  https://hydra.nixos.org/build/285912826
✖ (Dependency failed)  libreoffice-24.8.3.2-wrapped  2025-01-14  https://hydra.nixos.org/build/285314856
✖ (Dependency failed)  libreoffice-24.8.3.2-wrapped  2025-01-07  https://hydra.nixos.org/build/284576739
✖ (Dependency failed)  libreoffice-24.8.3.2-wrapped  2024-12-25  https://hydra.nixos.org/build/282664152
✖ (Dependency failed)  libreoffice-24.8.3.2-wrapped  2024-12-20  https://hydra.nixos.org/build/282384054
```
### Can Hydra reproduce this build failure?

No, Hydra cannot reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/289442817

### Relevant log output
```console
(anonymous namespace)::testShapesHyperlink::Load_Verify_Reload_Verify finished in: 307ms
[_RUN_____] (anonymous namespace)::testListFormatOdt::Load_Verify_Reload_Verify
file:///build/libreoffice-24.8.3.2//sw/qa/extras/odfexport/data//listformat.odt:
255
(anonymous namespace)::testListFormatOdt::Load_Verify_Reload_Verify finished in: 270ms
[_RUN_____] (anonymous namespace)::testStyleLink::TestBody
file:///build/libreoffice-24.8.3.2//sw/qa/extras/odfexport/data//style-link.fodt:
(anonymous namespace)::testStyleLink::TestBody finished in: 70ms
[_RUN_____] (anonymous namespace)::tdf120972::TestBody
file:///build/libreoffice-24.8.3.2//sw/qa/extras/odfexport/data//table_number_format_3.docx:
(anonymous namespace)::tdf120972::TestBody finished in: 274ms
[_RUN_____] (anonymous namespace)::testTdf114287::Load_Verify_Reload_Verify
file:///build/libreoffice-24.8.3.2//sw/qa/extras/odfexport/data//tdf114287.odt:
316
(anonymous namespace)::testTdf114287::Load_Verify_Reload_Verify finished in: 331ms
[_RUN_____] (anonymous namespace)::testSectionColumnSeparator::Load_Verify_Reload_Verify
file:///build/libreoffice-24.8.3.2//sw/qa/extras/odfexport/data//section-columns-separator.fodt:
276
(anonymous namespace)::testSectionColumnSeparator::Load_Verify_Reload_Verify finished in: 291ms
[_RUN_____] (anonymous namespace)::testTdf78510::Load_Verify_Reload_Verify
file:///build/libreoffice-24.8.3.2//sw/qa/extras/odfexport/data//WordTest_edit.odt:
308
(anonymous namespace)::testTdf78510::Load_Verify_Reload_Verify finished in: 324ms
[_RUN_____] (anonymous namespace)::testParagraphMarkerMarkupRoundtrip::TestBody
file:///build/libreoffice-24.8.3.2//sw/qa/extras/odfexport/data//ParagraphMarkerMarkup.fodt:
(anonymous namespace)::testParagraphMarkerMarkupRoundtrip::TestBody finished in: 270ms
[_RUN_____] (anonymous namespace)::testCommentStyles::TestBody
private:factory/swriter:
(anonymous namespace)::testCommentStyles::TestBody finished in: 270ms
[_RUN_____] (anonymous namespace)::testTdf150408_IsLegal::TestBody
file:///build/libreoffice-24.8.3.2//sw/qa/extras/odfexport/data//IsLegal.fodt:
(anonymous namespace)::testTdf150408_IsLegal::TestBody finished in: 274ms
[_RUN_____] (anonymous namespace)::testTdf159382::TestBody
file:///build/libreoffice-24.8.3.2//sw/qa/extras/odfexport/data//footnote_spacing_hanging_para.docx:
(anonymous namespace)::testTdf159382::TestBody finished in: 540ms
[_RUN_____] (anonymous namespace)::testTdf159438::TestBody
file:///build/libreoffice-24.8.3.2//sw/qa/extras/odfexport/data//bookmark_order.fodt:
(anonymous namespace)::testTdf159438::TestBody finished in: 266ms
[_RUN_____] (anonymous namespace)::testTdf160700::TestBody
file:///build/libreoffice-24.8.3.2//sw/qa/extras/odfexport/data//tdf160700.odt:
(anonymous namespace)::testTdf160700::TestBody finished in: 282ms
[_RUN_____] (anonymous namespace)::testTdf160253_ordinary_numbering::TestBody
file:///build/libreoffice-24.8.3.2//sw/qa/extras/odfexport/data//tdf160253_ordinary_numbering.fodt:
(anonymous namespace)::testTdf160253_ordinary_numbering::TestBody finished in: 290ms
[_RUN_____] (anonymous namespace)::testTdf160253_outline_numbering::TestBody
file:///build/libreoffice-24.8.3.2//sw/qa/extras/odfexport/data//tdf160253_outline_numbering.fodt:
(anonymous namespace)::testTdf160253_outline_numbering::TestBody finished in: 289ms
[_RUN_____] (anonymous namespace)::testTableInFrameAnchoredToPage::TestBody
file:///build/libreoffice-24.8.3.2//sw/qa/extras/odfexport/data//table_in_frame_to_page.fodt:
(anonymous namespace)::testTableInFrameAnchoredToPage::TestBody finished in: 268ms
[_RUN_____] (anonymous namespace)::testDeletedTableAutostylesExport::TestBody
file:///build/libreoffice-24.8.3.2//sw/qa/extras/odfexport/data//deleted_table.fodt:
(anonymous namespace)::testDeletedTableAutostylesExport::TestBody finished in: 270ms
[_RUN_____] (anonymous namespace)::testTdf160877::Load_Verify_Reload_Verify
file:///build/libreoffice-24.8.3.2//sw/qa/extras/odfexport/data//tdf160877.odt:
410
(anonymous namespace)::testTdf160877::Load_Verify_Reload_Verify finished in: 426ms
[_RUN_____] (anonymous namespace)::testMidnightRedlineDatetime::TestBody
file:///build/libreoffice-24.8.3.2//sw/qa/extras/odfexport/data//midnight_redline.fodt:
/build/libreoffice-24.8.3.2/test/source/xmltesttools.cxx:209:(anonymous namespace)::testMidnightRedlineDatetime::TestBody
equality assertion failed
- Expected: 2001-01-01T00:00:00
- Actual  : 1970-01-01T00:00:00Z
- In <>, XPath contents of child does not match
(anonymous namespace)::testMidnightRedlineDatetime::TestBody finished in: 280ms
xmltesttools.cxx:209:Assertion
Test name: (anonymous namespace)::testMidnightRedlineDatetime::TestBody
equality assertion failed
- Expected: 2001-01-01T00:00:00
- Actual  : 1970-01-01T00:00:00Z
- In <>, XPath contents of child does not match
Failures !!!
Run: 81   Failure total: 1   Failures: 1   Errors: 0
Error: a unit test failed, please do one of:
make CppunitTest_sw_odfexport2 CPPUNITTRACE="gdb --args"
    # for interactive debugging on Linux
make CppunitTest_sw_odfexport2 VALGRIND=memcheck
    # for memory checking
make CppunitTest_sw_odfexport2 DEBUGCPPUNIT=TRUE
    # for exception catching
You can limit the execution to just one particular test by:
[LNK] CppunitTest/libtest_vcl_pdfexport2.so
make CPPUNIT_TEST_NAME="testXYZ" ...above mentioned params...
make[1]: *** [/build/libreoffice-24.8.3.2/solenv/gbuild/CppunitTest.mk:128: /build/libreoffice-24.8.3.2/workdir/CppunitTest/sw_odfexport2.test] Error 1
[CUT] vcl_pdfexport2
[LNK] CppunitTest/libtest_sc_ucalc.so
[CUT] sc_ucalc
[SLC] vcl
make[1]: Target 'slowcheck' not remade because of errors.
[LNK] CppunitTest/libtest_sc_ucalc_copypaste.so
[CUT] sc_ucalc_copypaste
[CHK] sc
[CHK] libreoffice
make: *** [Makefile:294: build] Error 2
make: Target 'unitcheck' not remade because of errors.
make: Target 'slowcheck' not remade because of errors.
```
### Additional context

The build fails for `aarch64-linux` architecture both locally and in hydra.

### System metadata

The build was performed using garnix CI: https://garnix.io/build/9zNY2DY9

### Notify maintainers

@7c6f434c
---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/381869
