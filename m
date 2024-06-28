From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildMozillaMach: icu and distutils build fixes
Date: Fri, 28 Jun 2024 17:58:19 +0000
Message-ID: <322905.c2197402665@nixpkgs.nixlore.dev>
In-Reply-To: <322905@nixpkgs.nixlore.dev>
References: <322905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322905#issuecomment-2197402665
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tests fail to build in adfko

```
afdko-aarch64-linux> FAILED tests/proofpdf_test.py::test_glyphs_2_7[waterfallplot-font.otf] - AssertionError: assert False
afdko-aarch64-linux> FAILED tests/proofpdf_test.py::test_hinting_data[waterfallplot-font_noHints.otf] - AssertionError: assert False
afdko-aarch64-linux> FAILED tests/proofpdf_test.py::test_hinting_data[waterfallplot-font_noStems.otf] - AssertionError: assert False
afdko-aarch64-linux> FAILED tests/proofpdf_test.py::test_waterfallplot[SourceSansPro-Black] - AssertionError: assert False
afdko-aarch64-linux> FAILED tests/proofpdf_test.py::test_waterfallplot[SourceSansPro-BlackIt] - AssertionError: assert False
afdko-aarch64-linux> = 5 failed, 1204 passed, 6 skipped, 332 deselected, 8 xfailed, 4656 warnings in 222.53s (0:03:42) =
