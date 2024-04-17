From: "codebam" <codebam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Foldingathome ROCM GPU Support
Date: Wed, 17 Apr 2024 18:55:16 +0000
Message-ID: <304868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/304868
X-GitHub-Login: codebam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
https://foldingforum.org/viewtopic.php?p=358294
Essentially this bug. Work Units download endlessly and cannot be completed due to crashing.

### Steps To Reproduce
Steps to reproduce the behavior:
1. gpu with rocm support
2. enable foldingathome and rocmPackages.clr.icd
3. run foldingathome

### Expected behavior
Work units would be executed and completed on gpu.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Log: https://r2.seanbehan.ca/a083b097-4abb-482e-909f-204df82a6d81

### Notify maintainers

@sergv

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.8.6, NixOS, 24.05 (Uakari), 24.05.20240417.edd8117`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/18p0lvi8gzlcj0nwnm6rhaqza5kg3g1g-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/304868
