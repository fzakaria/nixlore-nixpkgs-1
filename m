From: "leon-thomm" <leon-thomm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pcloud broken
Date: Mon, 08 Jul 2024 19:33:11 +0000
Message-ID: <325629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/325629
X-GitHub-Login: leon-thomm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

The `pcloud` package runs into a segmentation fault.

### Steps To Reproduce

```bash
$ NIXPKGS_ALLOW_UNFREE=1 nix-shell -p pcloud -I nixpkgs=https://github.com/NixOS/nixpkgs/archive/e89cf1c932006531f454de7d652163a9a5c86668.tar.gz
[nix-shell:~]$ pcloud
Segmentation fault (core dumped)
```

### Expected behavior

application launches

### Additional context

I experience this issue since version 1.12.0. Version 1.11.0 seems to work fine.

### Notify maintainers

@Patryk27 

### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.36, NixOS, 24.11 (Vicuna), 24.11pre647193.9f4128e00b0a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.4`
 - channels(root): `"nixos, nixpkgs-24.05"`
 - nixpkgs: `/home/leon/.nix-defexpr/channels/nixpkgs`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/325629
