From: "OliverOffing" <OliverOffing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mullvad-exclude returns "Failed to launch the process"
Date: Wed, 04 Sep 2024 16:48:19 +0000
Message-ID: <339582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/339582
X-GitHub-Login: OliverOffing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Can't use `mullvad-exclude`.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Set up MullvadVPN with `services.mullvad-vpn = { enable = true; enableExcludeWrapper = true; };`.
2. Run `nixos-rebuild switch --upgrade`.
3. (Try to) run `mullvad-exclude`.

### Expected behavior
I should be able to use the `mullvad-exclude` command.

### Screenshots
![image](https://github.com/user-attachments/assets/f1b4e353-702e-40f0-85cc-3d56661002f8)

### Additional context
Add any other context about the problem here.
```
❯ mullvad version
Current version       : 2024.3
Is supported          : true
Suggested upgrade     : 2024.5
Latest stable version : 2024.5

❯ which mullvad-exclude
/run/wrappers/bin/mullvad-exclude
```
### Notify maintainers

@Br1ght0ne  @ymarkus  @AtaraxiaSjel  @r-ryantm @ajs124 @athre0z @Enzime

(Hope I'm not spamming y'all, I'm just trying to follow instructions.)

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.9.7, NixOS, 24.05 (Uakari), 24.05.4469.6e99f2a27d60`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - channels(g): `""`
 - channels(root): `"nixos-24.05, nixos-hardware, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/339582
