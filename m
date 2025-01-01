From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python312Packages.strawberry-graphql
Date: Wed, 01 Jan 2025 17:25:04 +0000
Message-ID: <369939.c2567086017@nixpkgs.nixlore.dev>
In-Reply-To: <369939@nixpkgs.nixlore.dev>
References: <369939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/369939#issuecomment-2567086017
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some tests are failing...
```bash
[...]
-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=============================== inline snapshot ================================
=========================== short test summary info ============================
FAILED tests/experimental/pydantic/test_fields.py::test_types[AnyHttpUrl-str] - AssertionError: assert <class 'pydantic.networks.AnyHttpUrl'> is <class 'str'>
FAILED tests/experimental/pydantic/test_fields.py::test_types[HttpUrl-str] - AssertionError: assert <class 'pydantic.networks.HttpUrl'> is <class 'str'>
FAILED tests/experimental/pydantic/test_fields.py::test_types[PostgresDsn-str] - AssertionError: assert <class 'pydantic.networks.PostgresDsn'> is <class 's...
FAILED tests/experimental/pydantic/test_fields.py::test_types[RedisDsn-str] - AssertionError: assert <class 'pydantic.networks.RedisDsn'> is <class 'str'>
= 4 failed, 1776 passed, 80 skipped, 8 xfailed, 4 xpassed, 71 warnings in 26.43s =
```
