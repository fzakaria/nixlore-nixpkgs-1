From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] systemd-stage-1: No longer experimental
Date: Fri, 27 Oct 2023 20:48:02 +0000
Message-ID: <263849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263849
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I really want systemd initrd to be unmarked as experimental before 23.11. To do that, these need to be merged:

- https://github.com/NixOS/nixpkgs/pull/262583
- https://github.com/NixOS/nixpkgs/pull/262854
- https://github.com/NixOS/nixpkgs/pull/263033
- https://github.com/NixOS/nixpkgs/pull/227633

The only remaining work after those is figuring out why one test fails in [the iscsi/multipath PR](https://github.com/NixOS/nixpkgs/pull/263417), and implementing `extraFiles` (which as far as I can tell is only used by `system/boot/uvesafb.nix`)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/263849
base-commit: 251b8dce73586014fea77f8e5286c3030702e417
