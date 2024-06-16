From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fira, fira-sans and fira-mono: the upstream source is outdated
Date: Sun, 16 Jun 2024 16:12:53 +0000
Message-ID: <320308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/320308
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Currently the fira, fira-sans e fira-mono packages use the source available in the [Mozilla github repository](https://github.com/mozilla/Fira).

According to [The Fira Story](https://bboxtype.com/fira/), this repository is not up to date:

> In 2016, with version 4.2, Mozilla decided to not put effort into the project anymore and in fact quit (please note that their Git is not up to date). Since 2016, we advance the project with the help of different partners.

The latest versions of the fonts are available at https://bboxtype.com/fira/.

### Notify maintainers

@rycee

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.9.4, NixOS, 24.11 (Vicuna), 24.11.git.3b18d2a9eac7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/320308
