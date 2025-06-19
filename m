From: "cronyakatsuki" <cronyakatsuki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Update_Request:_ryzen-smu_0.1.5-unstable-2024-01-03_=E2=86=92_a?= =?utf-8?q?mkillam/ryzen=5Fsmu_master?=
Date: Thu, 19 Jun 2025 14:52:05 +0000
Message-ID: <418178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/418178
X-GitHub-Login: cronyakatsuki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Package name

ryzen_smu

### Upstream version

9f9569f

### Nixpkgs version

0.1.5

### Changelog

_No response_

### Additional context

The current version of ryzen_smu uses old not update version of the module which now has issues with new kernel versions. The new updated version of the module is hosted now in https://github.com/amkillam/ryzen_smu repo.

The current version of ryzen smu lead to this error in dmesg logs and inability to use `ryzenadj --info`:
```
[   22.655922] ryzen_smu: loading out-of-tree module taints kernel.
[   22.656606] ryzen_smu: loading version: 0.1.5
[   22.656610] ryzen_smu: CPUID: family 0x17, model 0x18, stepping 0x1, package 0x0
[   22.656614] ryzen_smu: Family Codename: Picasso
[   22.657140] ryzen_smu: SMU v4.30.70.0
[   27.532830] ryzen_smu 0000:00:00.0: python3.12: Unexpected write to kernel-exclusive config offset b8
```

### Notify maintainers

@Cryolitia @PhDyellow 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this package update does not yet exist in an [open pull request](https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+is%3Apr+label%3A%228.has%3A+package+%28update%29%22) or in [Nixpkgs Unstable](https://search.nixos.org/packages?channel=unstable).
- [x] I assert that this is not a [duplicate of any known issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%229.needs%3A+package+%28update%29%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/418178
