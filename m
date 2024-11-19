From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: scipy (test timeout)
Date: Tue, 19 Nov 2024 07:03:39 +0000
Message-ID: <357169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/357169
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Steps To Reproduce

1. build `python312Packages.scipy`
2. observe the test timeout (at least that is what I think it is)

## Build log

Build Log
```
=========================== short test summary info ============================
       > FAILED lib/python3.12/site-packages/scipy/optimize/tests/test_milp.py::test_milp_timeout_16545[options0-Time limit reached. (HiGHS Status 13:] - assert None is not None
       > = 1 failed, 61056 passed, 2980 skipped, 251 xfailed, 14 xpassed, 154 warnings in 7310.92s (2:01:50) =
```
## Metadata

doesn't matter

## Notify maintainers

@doronbehar

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/357169
