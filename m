From: "adam248" <adam248@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: musescore: none of the panels that dock appear when I try to toggle it (like Timeline, Mixer, etc)
Date: Sat, 21 Sep 2024 08:27:45 +0000
Message-ID: <343456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/343456
X-GitHub-Login: adam248
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
In both versions 4.4.1 and 4.4.2, none of the panels that dock appear when trying to toggle them.

This bug was found by 3 people in this issue: https://github.com/NixOS/nixpkgs/pull/342291#issuecomment-2353039367

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install `musescore` versions `4.4.1` or `4.4.2` and
2. Open musescore normally
3. Open any score
4. Toggle Mixer or Timeline or any other docking panel.

### Expected behavior
The docking panels should show and hide after each toggle.

### Screenshots
![image](https://github.com/user-attachments/assets/b47ae5f3-d38f-4f24-bb3a-0ea493c2c604)

### Additional context
- I have `muse-sounds-manager` installed and downloaded all the default sounds (though I am not sure if muse-sounds-manager is part of the problem. I tried removing `~/.local/share/MuseSampler` and running musescore and it was still broken.

- Seems like it might be incompatibility with our version of Qt.

### Notify maintainers

@orivej @doronbehar @vandenoever

### Metadata
```console
  - system: `"x86_64-linux"`
 - host os: `Linux 6.11.0, NixOS, 24.05 (Uakari), 24.05.5169.dbebdd67a600`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - channels(root): `"home-manager-24.05.tar.gz, nixos-24.05, nixpkgs, unstable"`
 - channels(adam): `"nixos-23.05-23.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/343456
