From: "steinuil" <steinuil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python3.11-psd-tools
Date: Wed, 27 Mar 2024 16:26:13 +0000
Message-ID: <299535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/299535
X-GitHub-Login: steinuil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
```
nix build github:NixOS/nixpkgs#python3.pkgs.psd-tools
```

### Build log

https://gist.github.com/steinuil/b0a0e4ec4cef0663d5214de33edc4ad8

Also fails on Hydra: https://hydra.nixos.org/build/254287921

### Additional context

I think the issue might be an old version of cython? Hydra lists python3.11-cython-0.29.36 which seems to be before [the offending functions were added](https://github.com/cython/cython/pull/3188/files)

### Notify maintainers

@onny 

### Metadata

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.22, NixOS, 24.05 (Uakari), 24.05.20240321.20f77aa`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - nixpkgs: `not found`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/299535
