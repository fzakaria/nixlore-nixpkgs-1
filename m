From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] python311Packages.sphinx: speed up tests with xdist
Date: Sat, 09 Mar 2024 16:48:48 +0000
Message-ID: <286742.c1986914908@nixpkgs.nixlore.dev>
In-Reply-To: <286742@nixpkgs.nixlore.dev>
References: <286742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286742#issuecomment-1986914908
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seeing various test fail randomly with this on python-updates e.g.:

```
FAILED tests/test_domain_cpp.py::test_domain_cpp_build_semicolon - AssertionError: assert 1 == 0
FAILED tests/test_ext_autodoc_autoclass.py::test_class_alias - AssertionError: assert [] == ['', '.. py:a...classes.Foo`']
FAILED tests/test_ext_autodoc_autoclass.py::test_class_alias_having_doccomment - AssertionError: assert [] == ['', '.. py:a...ocstring', '']
FAILED tests/test_ext_autodoc_autoclass.py::test_class_alias_for_imported_object_having_doccomment - AssertionError: assert [] == ['', '.. py:a...ocstring', '']
FAILED tests/test_ext_autodoc_autoclass.py::test_decorators - AssertionError: assert [] == ['', '.. py:c...ecorator', '']
