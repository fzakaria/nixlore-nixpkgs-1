From: "GamerBene19" <GamerBene19@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Update_Request:_makemkv_2.0.0_=E2=86=92_2.1.0?=
Date: Fri, 11 Dec 2026 22:45:00 +0000
Message-ID: <601067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/601067
X-GitHub-Login: GamerBene19
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261211224500.Zfp3bILJcfPgUiMdb-4tkLIxABHs2uJwcIKudeiDnr8@z>

### Nixpkgs version

- Unstable (27.05)

### Package name

makemkv

### Upstream version

2.1.0

### Nixpkgs version

2.0.0

### Changelog

https://www.makemkv.com/download/history

### Additional context

Seems like -bin is at 2.1.0 while -oss is a 2.1.1 (unsure if it also was like this previously).
I get these sums for the downloaded files
```bash
[~/Downloads] <> * sha256sum makemkv-*
4f8b9d23bca6721193faf65be88acfa02513a7a683cb4deaf87cf17170c51b79  makemkv-bin-2.1.0.tar.gz
96b9ff3a4695544ec420b3b92da188d2e5e12724d287f7a0e5d6fba6f0e2efe5  makemkv-oss-2.1.1.tar.gz
[~/Downloads] <> * nix-prefetch-url file:///$(pwd)/makemkv-bin-2.1.0.tar.gz
path is '/nix/store/gsprhflcskmkphpl8zi834axqhvjybyh-makemkv-bin-2.1.0.tar.gz'
0y8vqmq73wbwz3m4vjw3lski69d0ry5fhnznza9i2wm6phirv2sg
[~/Downloads] <> * nix-prefetch-url file:///$(pwd)/makemkv-oss-2.1.1.tar.gz
path is '/nix/store/7ib507nlph2apa2iy0lkbjb334mqxbil-makemkv-oss-2.1.1.tar.gz'
1rggwbqadyynwnhgg1yj4hky3rfji2hjvfdk4324wm4m8qxgzfcn
[~/Downloads] <> * nix-prefetch-url https://download.makemkv.com/download/makemkv-bin-2.1.0.tar.gz
path is '/nix/store/gsprhflcskmkphpl8zi834axqhvjybyh-makemkv-bin-2.1.0.tar.gz'
0y8vqmq73wbwz3m4vjw3lski69d0ry5fhnznza9i2wm6phirv2sg
[~/Downloads] <> * nix-prefetch-url https://download.makemkv.com/download/makemkv-oss-2.1.1.tar.gz
path is '/nix/store/7ib507nlph2apa2iy0lkbjb334mqxbil-makemkv-oss-2.1.1.tar.gz'
1rggwbqadyynwnhgg1yj4hky3rfji2hjvfdk4324wm4m8qxgzfcn
[~/Downloads] <> * nix-prefetch-url https://download.makemkv.com/download/makemkv-oss-2.1.0.tar.gz
path is '/nix/store/nm1hiz9hakxjfip3qbbghzxmxzwg3q6r-makemkv-oss-2.1.0.tar.gz'
0q9i7y829iqdw6xfac8895ryjd89ji9la3wh2xc49cihf3j2689m # <= different from oss-2.1.1
```
### Notify maintainers

@jchv

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this package update does not yet exist in an [open pull request](https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+is%3Apr+label%3A%228.has%3A+package+%28update%29%22) or in [Nixpkgs Unstable](https://search.nixos.org/packages?channel=unstable).
- [x] I assert that this is not a [duplicate of any known issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%229.needs%3A+package+%28update%29%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/601067
