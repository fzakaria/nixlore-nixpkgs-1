From: "TheRedstoneDEV-DE" <TheRedstoneDEV-DE@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: librewolf
Date: Mon, 26 Aug 2024 15:53:45 +0000
Message-ID: <337498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/337498
X-GitHub-Login: TheRedstoneDEV-DE
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build *librewolf*

### Build log

```
last 10 log lines:
       > patching file widget/gtk/MozContainerWayland.h
       > Reversed (or previously applied) patch detected!  Assume -R? [n]
       > Apply anyway? [n]
       > Skipping patch.
       > 2 out of 2 hunks ignored -- saving rejects to file widget/gtk/MozContainerWayland.h.rej
       > patching file widget/gtk/moz.build
       > Reversed (or previously applied) patch detected!  Assume -R? [n]
       > Apply anyway? [n]
       > Skipping patch.
       > 3 out of 3 hunks ignored -- saving rejects to file widget/gtk/moz.build.rej
```
 For full logs: [here](https://gist.github.com/TheRedstoneDEV-DE/ab315e92a0111bd2a8764462e9e753f4).

### Additional context

I just wanted to update the system and got an librewolf build error (I am using librewolf from stable right now, as a workaround)
I suppose this issue happened because of an auto-update of the librewolf source-code to 129.0.1, but I could be wrong.

### Notify maintainers

@squalus  @dotlambda 

### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.47, NixOS, 24.11 (Vicuna), 24.11.20240821.c374d94`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - channels(root): `"nixos-24.05"`
 - nixpkgs: `/nix/store/j8pbrsb3nybdap3hhg9kw0ffqd4rlbx6-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/337498
