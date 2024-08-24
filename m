From: "uzytkownik" <uzytkownik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vscodium last update broke multiple extentions
Date: Sat, 24 Aug 2024 08:59:19 +0000
Message-ID: <336977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/336977
X-GitHub-Login: uzytkownik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
vscodium does not load multiple extentions

### Steps To Reproduce
1. Install vscodium with extentions like: `pkgs.vscode-extensions.rust-lang.rust-analyzer`, `pkgs.vscode-extensions.mkhl.direnv`, `pkgs.vscode-extensions.kahole.magit`, `pkgs.vscode-extensions.bbenoist.nix`, `pkgs.vscode-extensions.eamodio.gitlens`, `pkgs.vscode-extensions.vadimcn.vscode-lldb` or `pkgs.vscode-extensions.james-yu.latex-workshop`

### Expected behavior
They don't show in list of installed plugins and they don't work

### Additional context
TOML plugin seems to work. In debug output they seems to be listed as installed locally.

Reverting the update of codium did not fixed the problem

### Notify maintainers

@ryand56 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.45, NixOS, 24.11 (Vicuna), 24.11pre669741.c374d94f1536`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - channels(root): `"nixos"`
 - channels(mpiechotka): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/336977
