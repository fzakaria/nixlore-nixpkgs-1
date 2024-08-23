From: "auroraanna" <auroraanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mediawiki: wfGetDB deprecated
Date: Fri, 23 Aug 2024 12:59:41 +0000
Message-ID: <336773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/336773
X-GitHub-Login: auroraanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The mediawiki-init service from the nixos mediawiki module prints `Deprecated: Use of wfGetDB was deprecated in MediaWiki 1.39. [Called from eval in /nix/store/5l29115zkw07afy0li8m74nc503vr1f6-mediawiki-full-1.42.1/share/mediawiki/maintenance/eval.php(126) : eval()'d code at line 1] in /nix/store/5l29115zkw07afy0li8m74nc503vr1f6-mediawiki-full-1.42.1/share/mediawiki/includes/debug/MWDebug.php on line 379`

### Steps To Reproduce
Steps to reproduce the behavior:
1. Enable mediawiki service in NixOS config
2. Rebuild
3. Start mediawiki-init.service

### Expected behavior
I did expect the nixos module not to use deprecated mediawiki php config options.

### Notify maintainers

@aanderse @Mic92

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.44, NixOS, 24.11 (Vicuna), 24.11.20240818.8a33541`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - channels(root): `""`
 - nixpkgs: `/nix/store/d9gbq853jvbccrz5g3y0irbwgc57w137-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/336773
