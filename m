From: "kilianar" <kilianar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python3Packages.ibm-cloud-sdk-core
Date: Wed, 20 Nov 2024 21:24:28 +0000
Message-ID: <357669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/357669
X-GitHub-Login: kilianar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Steps To Reproduce

Steps to reproduce the behavior:

1. build *python3Packages.ibm-cloud-sdk-core*

## Build log

Relevant part:
```
> Executing pytestCheckPhase
> Disabled tests path "test_integration/" does not exist. Aborting
```
## Additional context

Build failure on hydra: https://hydra.nixos.org/build/278250656

Removing `"test_integration"` from `disabledTestPaths` does not resolve the issue, as it causes numerous tests to fail.

## Notify maintainers
@globin

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/357669
