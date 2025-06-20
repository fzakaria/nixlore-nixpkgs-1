From: "meenzen" <meenzen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: matrix-synapse-unwrapped
Date: Fri, 20 Jun 2025 20:28:26 +0000
Message-ID: <418528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/418528
X-GitHub-Login: meenzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce
```bash
nix build "github:NixOS/nixpkgs/08f22084e6085d19bcfb4be30d1ca76ecb96fe54#matrix-synapse-unwrapped"
```
### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/300618964

### Relevant log output
```console
tests.storage.test_user_directory.UserDirectoryStoreTestCase.test_search_user_dir_dotted_dotless_i_case_insensitivity
tests.storage.test_user_directory.UserDirectoryStoreTestCaseWithIcu.test_search_user_dir_dotted_dotless_i_case_insensitivity
===============================================================================
[FAIL]
Traceback (most recent call last):
  File "/build/source/tests/media/test_html_preview.py", line 329, in test_no_tree
    self.assertIsNone(tree)
  File "/nix/store/avgafrfq80hx92p98m60wh2khmnmxrzc-python3-3.13.4/lib/python3.13/unittest/case.py", line 1303, in assertIsNone
    self.fail(self._formatMessage(msg, standardMsg))
twisted.trial.unittest.FailTest: <Element html at 0xffffea96f180> is not None

tests.media.test_html_preview.OpenGraphFromHtmlTestCase.test_no_tree
-------------------------------------------------------------------------------
Ran 4076 tests in 436.253s

FAILED (skips=167, failures=1, successes=3908)
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.33, NixOS, 25.11 (Xantusia), 25.11.20250619.08f2208`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - channels(root): `"nixos-24.11"`
 - nixpkgs: `/nix/store/k948lhivp5zpgswwnikm14hh6hqbjwcg-source`

### Notify maintainers

@sumnerevans @Ma27 @fadenb @mguentner @dali99 @NickCao @teutat3s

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
GitHub: https://github.com/NixOS/nixpkgs/issues/418528
