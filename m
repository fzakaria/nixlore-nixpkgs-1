From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: SDDM does not accept password
Date: Tue, 23 Jan 2024 07:39:31 +0000
Message-ID: <283135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/283135
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Describe the bug
-------------------------------------------------------------------------------------
I have recently added a user hashed password and turned ```mutableUsers``` to ```false```. Upon doing that, sddm no longer recognizes any password as being correct. I can however log in fine into the tty with the user and the new password.

Steps To Reproduce
-------------------------------------------------------------------------------------
Steps to reproduce the behavior:
1. Turn of mutableUsers and change the hashed password;
2. Reboot the computer;
3. Try to type the new password into the sddm instance.

Expected behavior
-------------------------------------------------------------------------------------
The new hashed password should work just fine with sddm *(even with mutableUsers set to false)*.

Metadata
-------------------------------------------------------------------------------------
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.7.0-zen3, NixOS, 24.05 (Uakari), 24.05.20240119.bbe7d8f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos-23.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/283135
