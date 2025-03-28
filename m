From: "n" <twohexed@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/11] Update chromium.nix
Date: Fri, 28 Mar 2025 15:17:03 +0000
Message-ID: <394028.patch.15ecc5f0703c@nixpkgs.nixlore.dev>
In-Reply-To: <394028@nixpkgs.nixlore.dev>
References: <394028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394028/commits/15ecc5f0703c167099130e54f1cf107d75026b95
X-GitHub-Login: 2hexed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

syntax error fix
---
 nixos/modules/programs/chromium.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/programs/chromium.nix b/nixos/modules/programs/chromium.nix
index 7848a764f4a1..6a7d69fbde9d 100644
--- a/nixos/modules/programs/chromium.nix
+++ b/nixos/modules/programs/chromium.nix
@@ -139,7 +139,7 @@ in
 
   config = {
     environment = {
-      systemPackages = lib.mkIf (cfg.enable && cfg.package != null) [ cfg.package ];;
+      systemPackages = lib.mkIf (cfg.enable && cfg.package != null) [ cfg.package ];
 
       etc = lib.mkIf cfg.enable {
         # for chromium
