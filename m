From: "networkException" <git@nwex.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Revert "nixos/chromium: Update description for `programs.chromium.enable`"
Date: Thu, 15 Aug 2024 00:38:55 +0000
Message-ID: <334726.patch.2f1a499d264a@nixpkgs.nixlore.dev>
In-Reply-To: <334726@nixpkgs.nixlore.dev>
References: <334726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334726/commits/2f1a499d264a7002a4d40502a92577d26f148f19
X-GitHub-Login: networkException
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 80656f196da5a1d05ae2b3c50d8e8433ecf7800f.

The main change to be reverted depends on this change, see the following
commit.
---
 nixos/modules/programs/chromium.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/programs/chromium.nix b/nixos/modules/programs/chromium.nix
index 65a334b46f0a..298a2197effa 100644
--- a/nixos/modules/programs/chromium.nix
+++ b/nixos/modules/programs/chromium.nix
@@ -17,7 +17,7 @@ in
 
   options = {
     programs.chromium = {
-      enable = lib.mkEnableOption "the {command}`chromium` web browser";
+      enable = lib.mkEnableOption "{command}`chromium` policies";
 
       package = lib.mkPackageOption pkgs "chromium" { };
 
