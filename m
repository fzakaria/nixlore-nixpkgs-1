From: "keysmashes" <keysmashes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: xfce.thunar: Bulk rename regular expressions broken (regression)
Date: Mon, 29 Jul 2024 18:30:15 +0000
Message-ID: <330911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/330911
X-GitHub-Login: keysmashes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Originally reported in #126618, the "regular expression" checkbox in Thunar's bulk renamer is disabled.

### Steps To Reproduce
1. Select multiple files.
2. Right-Click → Rename.
3. Select "Search & Replace"

### Expected behavior
 The "Regular Expression" option can be checked.

### Additional context
It looks to me like Thunar now wants wants pcre2, not pcre. https://github.com/xfce-mirror/thunar/blob/40575c2b0a13686797bf792bbd76253688e710cf/plugins/thunar-sbr/thunar-sbr-replace-renamer.c#L194-L202

### Notify maintainers

@bobby285271 @romildo @muscaln

### Metadata
```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.42, NixOS, 24.11 (Vicuna), 24.11.20240727.b73c222`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.90.0`
 - nixpkgs: `/etc/nixpkgs/channels/nixpkgs`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/330911
