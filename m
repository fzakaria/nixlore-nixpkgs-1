From: "IsaacZD" <IsaacZD@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Microsoft Edge fails to sync settings for work account
Date: Sat, 21 Sep 2024 01:52:51 +0000
Message-ID: <343401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/343401
X-GitHub-Login: IsaacZD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I want to use my work account with Microsoft Edge but it fails to sync anything for me. My personal account works without issue, only work account fails. I also tried Flatpak version and it works well even with work account.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Launch Microsoft Edge
2. Login work microsoft account
3. Turn on sync, notice it fails and nothing is synced

### Expected behavior
Data are synced

### Screenshots


### Additional context
```console
[369:399:0920/200931.365923:ERROR:edge_encryption_keys_manager_aad.cc(571)] Failed to initialize EncryptionKeysProtector.
[369:399:0920/200931.365949:ERROR:edge_encryption_keys_manager_aad.cc(195)] Got invalid encryption keys!
```

### Notify maintainers
@zanculmarktum 
@kuwii 
@rhysmdnz 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.164, NixOS, 24.11 (Vicuna), 24.11.20240728.52ec9ac`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - nixpkgs: `/etc/nix/path/nixpkgs`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/343401
