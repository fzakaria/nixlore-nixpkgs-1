From: "atimofeev" <atimofeev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Backport_to_Stable:_linuxPackages.nvidiaPackages.latest_565.77_?= =?utf-8?q?=E2=86=92_575.57.08?=
Date: Sat, 14 Jun 2025 19:17:47 +0000
Message-ID: <416768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/416768
X-GitHub-Login: atimofeev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Package name

linuxPackages.nvidiaPackages.latest

### Version in unstable

575.57.08

### Version in stable

565.77

### Reasoning for backport

Basically, we should resolve nvidia build issue on linux 6.15, which was resolved for unstable in #411829 via #412157

### Notify maintainers


@Kiskae @edwtjo @NickCao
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
GitHub: https://github.com/NixOS/nixpkgs/issues/416768
