From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/chromium: Update description for `programs.chromium.enable`
Date: Sun, 11 Aug 2024 23:38:23 +0000
Message-ID: <334012.patch.80656f196da5@nixpkgs.nixlore.dev>
In-Reply-To: <334012@nixpkgs.nixlore.dev>
References: <334012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334012/commits/80656f196da5a1d05ae2b3c50d8e8433ecf7800f
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/chromium.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/programs/chromium.nix b/nixos/modules/programs/chromium.nix
index 298a2197effa..65a334b46f0a 100644
--- a/nixos/modules/programs/chromium.nix
+++ b/nixos/modules/programs/chromium.nix
@@ -17,7 +17,7 @@ in
 
   options = {
     programs.chromium = {
-      enable = lib.mkEnableOption "{command}`chromium` policies";
+      enable = lib.mkEnableOption "the {command}`chromium` web browser";
 
       package = lib.mkPackageOption pkgs "chromium" { };
 
