From: "naphcx" <naphcx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Backport_to_Stable:_lego_4.19.2_=E2=86=92_4.22.2?=
Date: Sun, 23 Mar 2025 03:09:50 +0000
Message-ID: <392259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/392259
X-GitHub-Login: naphcx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Package name

lego

### Version in unstable

4.22.2

### Version in stable

4.19.2

### Reasoning for backport

The lego package in stable uses a deprecated API URL for acme-dns with the registrar Porkbun. This breaks the security.acme.certs option for Porkbun customers. Additionally, newer versions of lego add support for multiple other registrars, which currently are not supported out of the box in stable. Apart from that, 4.21.0 fixes a nasty bug that caused TXT records on inwx to be deleted indiscriminately after the acme-dns challenge is completed, which could really mess with people's infra. A backport to stable would be wonderful! <3

### Notify maintainers

@aanderse
@arianvp
@emilazy
@flokli
@m1cr0man

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this backport does not yet exist in an [open pull request](https://github.com/NixOS/nixpkgs/pulls?q=is%3Apr+in%3Atitle+backport).
- [x] I assert that this is not a [duplicate of any known issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+label%3A%229.needs%3A+port+to+stable%22+).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/392259
