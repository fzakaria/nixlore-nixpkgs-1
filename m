From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gose: 0.8.0 -> 0.9.0
Date: Sat, 30 Nov 2024 13:16:38 +0000
Message-ID: <360419.patch.2a7b55c54bd1@nixpkgs.nixlore.dev>
In-Reply-To: <360419@nixpkgs.nixlore.dev>
References: <360419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360419/commits/2a7b55c54bd145e4bb83be6e564cca721cf3031a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gose/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/go/gose/package.nix b/pkgs/by-name/go/gose/package.nix
index 747d054878e7..2f62d9706b69 100644
--- a/pkgs/by-name/go/gose/package.nix
+++ b/pkgs/by-name/go/gose/package.nix
@@ -7,7 +7,7 @@
   lib,
 }:
 let
-  version = "0.8.0";
+  version = "0.9.0";
   rev = "a1e92b4bcdaf81d5b5e8f3edab60e33549e9009b";
 
   src = fetchFromGitHub {
