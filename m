From: "SaltyKitkat" <SaltyKitkat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Plasma 5: should not set `services.xserver.displayManager.defaultSession`
Date: Mon, 26 Feb 2024 06:07:17 +0000
Message-ID: <291501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/291501
X-GitHub-Login: SaltyKitkat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Since there were bugs in plasma wayland, we added [this](https://github.com/NixOS/nixpkgs/blob/e3474e1d1e53b70e2b2af73ea26d6340e82f6b8b/nixos/modules/services/x11/desktop-managers/plasma5.nix#L411-L414) in #143673.

However, since plasma wayland seems working fine today, maybe we should remove this workaround.

Also, this might lead to ignorant of session history if I don't misunderstand [this](https://github.com/NixOS/nixpkgs/blob/e3474e1d1e53b70e2b2af73ea26d6340e82f6b8b/nixos/modules/services/x11/display-managers/lightdm.nix#L204C7-L204C103), which is surprising to the user.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/291501
