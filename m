From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.pip-tools: fix build
Date: Thu, 18 Jan 2024 20:40:49 +0000
Message-ID: <281820.c1899172887@nixpkgs.nixlore.dev>
In-Reply-To: <281820@nixpkgs.nixlore.dev>
References: <281820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281820#issuecomment-1899172887
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Python 3.12 two more tests fail for me.

```bash
[...]
-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_sync.py::test_diff_should_not_uninstall - AssertionError: assert {'distribute'...ols', 'wheel'} == set()
FAILED tests/test_cli_compile.py::test_combine_different_extras_of_the_same_package[backtracking resolver] - AssertionError: assert 'fake-colorfu...irements.in\n' == 'fake-colorfu...ir...
=========== 2 failed, 723 passed, 333 warnings in 104.22s (0:01:44) ============
``
