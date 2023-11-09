From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/installer: remove nixos-option compat shim
Date: Thu, 09 Nov 2023 17:58:22 +0000
Message-ID: <266509.patch.1d6b03af9a7c@nixpkgs.nixlore.dev>
In-Reply-To: <266509@nixpkgs.nixlore.dev>
References: <266509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266509/commits/1d6b03af9a7c8c4f0656a77cc7c9a4a84f210058
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's been two years.
---
 nixos/modules/installer/tools/nixos-option/default.nix | 1 -
 1 file changed, 1 deletion(-)
 delete mode 100644 nixos/modules/installer/tools/nixos-option/default.nix

diff --git a/nixos/modules/installer/tools/nixos-option/default.nix b/nixos/modules/installer/tools/nixos-option/default.nix
deleted file mode 100644
index 061460f38a3b..000000000000
--- a/nixos/modules/installer/tools/nixos-option/default.nix
+++ /dev/null
@@ -1 +0,0 @@
-{ pkgs, ... }: pkgs.nixos-option
