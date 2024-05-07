From: "jemand771" <jemand771@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vesktop: "your c++ library is too old to run venmic"
Date: Tue, 07 May 2024 17:28:20 +0000
Message-ID: <309897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/309897
X-GitHub-Login: jemand771
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Trying to screenshare in vesktop reports the following problem/warning:
> Failed to retrieve Audio Sources because your C++ library is too old to run [venmic](https://github.com/Vencord/venmic).
> See [this guide](https://gist.github.com/Vendicated/b655044ffbb16b2716095a448c6d827a) for possible solutions

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install vesktop (from unstable in my case)
2. Join any voice channel
3. Open the screenshare dialog

### Expected behavior
A list of audio sources (applications) should be displayed

### Screenshots

screenshare dialog
![image](https://github.com/NixOS/nixpkgs/assets/19669567/4e55a2a8-8549-4cea-ac21-ea26b93eae6e)

### Additional context
I initially ran into #306374 (pr: #306421) which prompted me to switch to unstable in the first place. My system is still on 23.11, but I pull vesktop from nixpkgs-unstable.
I'm new to nix+nixos (hi!) but as far as I can understand, this should still work.

Unlike the linked issue's reporter, I'm on x11 which I assume is why it's working for them but not me.

### Notify maintainers

@getchoo @Scrumplex @vgskye @pluiedev

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[willy@nixbox:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.90, NixOS, 23.11 (Tapir), 23.11.20240504.651b470`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos-23.11, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/309897
