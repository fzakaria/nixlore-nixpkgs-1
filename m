From: "corbinwunderlich" <corbinwunderlich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: virtualgl: LD_PRELOAD cannot be preloaded (wrong ELF class: ELFCLASS64)
Date: Tue, 05 Nov 2024 00:00:16 +0000
Message-ID: <353731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/353731
X-GitHub-Login: corbinwunderlich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
vglrun does not work, as it fails to preload libdlfaker.so and libvglfaker.so

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install virtualgl
2. Setup an xpra session (not necessary, just what I am trying to do)
3. Try to run anything with vglrun

### Expected behavior
It does not error out, and it uses the correct renderer, and not llvmpipe.

### Screenshots
![image](https://github.com/user-attachments/assets/0b6de39a-6f76-423a-b05d-a9555a974ed4)

### Notify maintainers
@abbradar

### Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.53, NixOS, 24.11 (Vicuna), 24.11.20241004.bc947f5`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.8`
 - channels(root): `"nixos-24.05, nixpkgs"`
 - nixpkgs: `/nix/store/sdzpqjwx7pdx6lsq6llyfqqf7hspp83c-source`

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/353731
