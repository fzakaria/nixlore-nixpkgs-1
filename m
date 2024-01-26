From: "cwp" <cwp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: llvm-16.0.6
Date: Fri, 26 Jan 2024 16:49:28 +0000
Message-ID: <284056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/284056
X-GitHub-Login: cwp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build -A libllvm

### Build log

[9gc2yymj7m5fc0hxxma2afyifbn86yj6-llvm-16.0.6.log](https://gist.github.com/cwp/4468627c2fbc3717a45344d8d1bb5da6)


### Additional context

Discovered this when trying to test #275701 

### Notify maintainers

Dunno who would be appropriate

### Metadata

```console
~> nix-shell -p nix-info --run "nix-info -m"
these 2 paths will be fetched (0.01 MiB download, 0.11 MiB unpacked):
  /nix/store/hrcw8p4cymhyb959w21ha5g1n3dm69n4-DarwinTools-1
  /nix/store/x2v35n7y8ihdwl73dzvjzjlgg4h4lsq9-nix-info
copying path '/nix/store/hrcw8p4cymhyb959w21ha5g1n3dm69n4-DarwinTools-1' from 'https://cache.nixos.org'...
copying path '/nix/store/x2v35n7y8ihdwl73dzvjzjlgg4h4lsq9-nix-info' from 'https://cache.nixos.org'...
 - system: `"aarch64-darwin"`
 - host os: `Darwin 23.1.0, macOS 14.1.2`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.13.3`
 - channels(root): `"nixpkgs"`
 - channels(cwp): `"23.11-23.11-darwin"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
 ```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/284056
