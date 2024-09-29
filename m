From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Problem with the Nvidia GPU
Date: Sun, 29 Sep 2024 09:25:01 +0000
Message-ID: <345255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/345255
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Sometimes my Nvidia GPU shuts down completely and I'm no longer able to use it unless I do a restart.  The GPU is an RTX 4060 (Laptop version). The GPU is still listed when running hyfetch or neofetch. But apps are not able to use it.

### Steps To Reproduce
Just use the system normally and the Nvidia GPU will just stop working.

### Expected behavior
Nvidia GPU not shutting down randomly.

### Screenshots
https://imgur.com/a/nvidia-3yEU8m9

### Additional context
This happens with both the stable and the beta drivers. I also tried switching between Offload mode and Sync mode. But the problem still persists.

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
- system: `"x86_64-linux"`
 - host os: `Linux 6.11.0, NixOS, 24.11 (Vicuna), 24.11pre685764.1925c603f17f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.7`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/345255
