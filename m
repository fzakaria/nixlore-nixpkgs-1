From: "schuelermine" <schuelermine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?clang-analyzer=E2=80=99s_scan-view:_ModuleNotFoundError:_No_mod?= =?utf-8?q?ule_named_'imp'?=
Date: Thu, 17 Oct 2024 22:04:55 +0000
Message-ID: <349404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/349404
X-GitHub-Login: schuelermine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
```none
Traceback (most recent call last):
  File "/nix/store/sff9aqyzw1frvs3559ywdlrn9kkmzlh4-clang-analyzer-14.0.6/bin/scan-view", line 9, in <module>
    import imp
ModuleNotFoundError: No module named 'imp'
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix shell nixpkgs#clang-analyzer`
2. `scan-view`

### Expected behavior
Whatever scan-view would normally do

### Notify maintainers

@thoughtpolice

### Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.11.2, NixOS, 24.11 (Vicuna), 24.11.20241009.5633bcf`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.8`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/60sn02zhawl3kwn0r515zff3h6hg6ydz-source`

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/349404
