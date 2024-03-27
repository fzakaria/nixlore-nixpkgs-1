From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cannot run `immersed-vr`: `ps: error while loading shared libraries: libgpg-error.so.0: cannot open shared object file: No such file or directory`
Date: Wed, 27 Mar 2024 21:30:21 +0000
Message-ID: <299591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/299591
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

I cannot run `immersed-vr`. When trying to run it, I get the following error:

```
[nix-shell:~/repos]$ immersed-vr 
ps: error while loading shared libraries: libgpg-error.so.0: cannot open shared object file: No such file or directory
```

### Steps To Reproduce

Steps to reproduce the behavior:

1. `[you@host:cwd]$ nix-shell -p immersed-vr`
2. `[nix-shellLcwd]$ immersed-vr`

### Expected behavior

`immersed-vr` runs.

### Screenshots

N.A. 

### Additional context

N.A.

### Notify maintainers

@haruki7049

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.78, NixOS, 23.11 (Tapir), 23.11.20240218.e0da498`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/299591
