From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: systemd stage 1 copies all udev link files from stage 2
Date: Sat, 13 Jul 2024 00:32:10 +0000
Message-ID: <326685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/326685
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/blob/591db34a9b4d569b003aed5936b55b04d3b947ee/nixos/modules/system/boot/networkd.nix#L2890-L2893

This copies all link files into stage 1, which may not be desirable. It's not even clear to me that this is needed anymore, since this was behavior copied from scripted stage 1, which had existed long before systemd stage 1.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/326685
