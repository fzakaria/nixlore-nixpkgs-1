From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.tree-sitter-markdown: 0.4.1 -> 0.5.0
Date: Tue, 27 May 2025 07:35:07 +0000
Message-ID: <411181.c2911479589@nixpkgs.nixlore.dev>
In-Reply-To: <411181@nixpkgs.nixlore.dev>
References: <411181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411181#issuecomment-2911479589
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This breaks `textual`:
```
=========================== short test summary info ============================
FAILED tests/text_area/test_languages.py::test_setting_builtin_language_via_attribute - ValueError: Incompatible Language version 15. Must be between 13 and 14
FAILED tests/text_area/test_languages.py::test_setting_builtin_language_via_constructor - ValueError: Incompatible Language version 15. Must be between 13 and 14
======= 2 failed, 2824 passed, 1 skipped, 4 xfailed, 1 warning in 22.47s =======
```
