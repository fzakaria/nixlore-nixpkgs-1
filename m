From: "Nivalux" <Nivalux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Backport to Stable: linuxPackages.nvidiaPackages.latest: 570.153.02 -> 575.64.03
Date: Mon, 07 Jul 2025 16:21:53 +0000
Message-ID: <423245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/423245
X-GitHub-Login: Nivalux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Package name

linuxPackages.nvidiaPackages.latest

### Version in unstable

575.64.03

### Version in stable

570.153.02

### Reasoning for backport

I sometimes have the issue of one display freezing, as mentioned in https://github.com/NVIDIA/open-gpu-kernel-modules/issues/739.
According to the comments the issue is resolved in 575.64.03.
Is it possible to backport this driver version to nixos 25.05?

If not, is there another way I can use it? Maybe by overriding the package?
Thank you!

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
GitHub: https://github.com/NixOS/nixpkgs/issues/423245
