From: "TheK0tYaRa" <TheK0tYaRa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Steam fails to display and/or start on unstable.hyprland or possibly through xwayland specifically
Date: Fri, 23 Feb 2024 04:08:06 +0000
Message-ID: <290752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/290752
X-GitHub-Login: TheK0tYaRa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Possible outcomes of running it are:
1. Black login window
2. See-through main window
3. Infinite loading user data

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install programs.steam from nixos (23.11) and programs.hyprland from nixos-unstable
2. Log in
3. Close steam
4. Launch steam

### Expected behavior
Steam main ui, functioning.

### Screenshots
![image](https://github.com/NixOS/nixpkgs/assets/27967034/49d73941-0179-47aa-a8ae-cc04c8cc3543)
![image](https://github.com/NixOS/nixpkgs/assets/27967034/63c230c1-94d2-4537-935a-f02d2f505ae5)
![image](https://github.com/NixOS/nixpkgs/assets/27967034/09f6f5ad-0f68-4d91-a791-f9f60722f2d3)

### Additional context
```
> hyprctl version
Hyprland, built from branch  at commit v0.35.0  ().
Date: 2024-02-05
```
#266260 is probably related.
Attempting to use unstable.steam instead is worse, steamwebhelper crashes and failing allowUnfreePredicate.

### Notify maintainers
@jagajaga @jonringer

### Metadata
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.78, NixOS, 23.11 (Tapir), 23.11.4575.526d051b128b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"home-manager-23.11.tar.gz, nixos-23.11, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/290752
