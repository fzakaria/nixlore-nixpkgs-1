From: "YaroKasear" <YaroKasear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: FZF missing /share/fzf.
Date: Thu, 11 Apr 2024 15:28:25 +0000
Message-ID: <303381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/303381
X-GitHub-Login: YaroKasear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The fzf-0.49.0 package is missing /share/fzf, which is causing the following to appear on my terminal whenever I start my shell: 

```console
[oh-my-zsh] fzf plugin: Cannot find fzf installation directory.
Please add `export FZF_BASE=/path/to/fzf/install/dir` to your .zshrc
```

Googling tells me FZF_BASE is supposed to indicate /usr/share/fzf, or in the case of nixpkgs/NixOS: ${pkgs.fzf}/share/fzf.

When I look at previous versions of the package, I see the directory is there, but not in  fzf-0.49.0.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install  fzf-0.49.0.
2. Open a terminal with oh-my-zsh's fzf plugin enabled.
3. See the error described above.

### Expected behavior
No message displayed and proper fzf integration where needed, and fzf's share directory being present.

### Notify maintainers

@Br1ght0ne
@ma27
@zowoq

### Metadata

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.25, NixOS, 24.05 (Uakari), 24.05.20240410.d6b3ddd`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - nixpkgs: `/nix/store/bjv2qk3gg1iv69rbama3q9aprcp6d9wp-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/303381
