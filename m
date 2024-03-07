From: "lunik1" <lunik1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Mission Center does not show GPU stats on AMD GPU
Date: Thu, 07 Mar 2024 23:10:49 +0000
Message-ID: <294143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/294143
X-GitHub-Login: lunik1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Since the update to 0.4.4 in #287820, mission center no longer displays GPU stats for my AMD graphics card.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Open mission center

### Expected behavior
GPU usage should be shown

### Additional context
I have an AMD Radeon RX 6800 XT.

The previous version contains these extra lines in the startup logs:
```
DRI driver not from this Mesa build ('24.0.1' vs '23.3.5')
failed to bind extensions
DRI driver not from this Mesa build ('24.0.1' vs '23.3.5')
failed to bind extensions
DRI driver not from this Mesa build ('24.0.1' vs '23.3.5')
failed to bind extensions

(missioncenter-gatherer:74376): Gatherer::GpuInfo-ERROR **: 23:6:36.43: Failed to get OpenGL information: No such file or directory (os error 2)
```

### Notify maintainers
@GaetanLepage


### Metadata
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.7.6, NixOS, 24.05 (Uakari), 24.05.20240229.1536926`
 - multi-user?: `yes`
 - sandbox: `relaxed`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos"`
 - channels(lunik1): `""`
 - nixpkgs: `/nix/store/lwyjz70qh12nq6cb7fixl85vryzxqm3c-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/294143
