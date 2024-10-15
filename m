From: "theotheroracle" <theotheroracle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: lime3ds
Date: Tue, 15 Oct 2024 21:31:06 +0000
Message-ID: <348891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/348891
X-GitHub-Login: theotheroracle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build lime3ds-2118.2

### Build log

[log](https://gist.github.com/theotheroracle/362833b8105cc76ab135a076f907bc53)

### Notify maintainers

@arthsmn 

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
hive@library : ~ ඞ
» nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.10.9-zen1, NixOS, 24.11 (Vicuna), 24.11.20241009.5633bcf`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.8`
 - channels(root): `""`
 - nixpkgs: `/nix/store/60sn02zhawl3kwn0r515zff3h6hg6ydz-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/348891
