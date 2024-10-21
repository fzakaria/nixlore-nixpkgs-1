From: "andre4ik3" <andre4ik3@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/10] Fix formatting
Date: Mon, 21 Oct 2024 11:26:57 +0000
Message-ID: <350219.patch.84979d0e523c@nixpkgs.nixlore.dev>
In-Reply-To: <350219@nixpkgs.nixlore.dev>
References: <350219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350219/commits/84979d0e523c0086a97169c86f8fb85e0b549f2e
X-GitHub-Login: andre4ik3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/hardware/apple-touchbar.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/hardware/apple-touchbar.nix b/nixos/modules/hardware/apple-touchbar.nix
index 7bb6ebe4e059..c60013686fb6 100644
--- a/nixos/modules/hardware/apple-touchbar.nix
+++ b/nixos/modules/hardware/apple-touchbar.nix
@@ -1,4 +1,9 @@
-{ config, lib, pkgs, ... }:
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
 
 with lib;
 let
