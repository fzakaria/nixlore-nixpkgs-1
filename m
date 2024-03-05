From: "Isabelle" <hi@f2k1.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/servers/nosql/mongodb/6.0.nix
Date: Tue, 05 Mar 2024 18:20:47 +0000
Message-ID: <293556.patch.6e7f80755a4a@nixpkgs.nixlore.dev>
In-Reply-To: <293556@nixpkgs.nixlore.dev>
References: <293556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293556/commits/6e7f80755a4ae673eae3742acdb20c0af1e9de7f
X-GitHub-Login: f2k1de
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/servers/nosql/mongodb/6.0.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/servers/nosql/mongodb/6.0.nix b/pkgs/servers/nosql/mongodb/6.0.nix
index e434a85397be..b17c41916928 100644
--- a/pkgs/servers/nosql/mongodb/6.0.nix
+++ b/pkgs/servers/nosql/mongodb/6.0.nix
@@ -10,7 +10,6 @@ buildMongoDB {
   sha256 = "sha256-BD3XrTdv4sCa3h37o1A2s3/R0R8zHiR59a4pY0RxLGU=";
   patches = [
     # Patches a bug that it couldn't build MongoDB 6.0 on gcc 13 because a include in ctype.h was missing
-    # PR at https://github.com/NixOS/nixpkgs/pull/293556
     ./fix-gcc-13-ctype-6_0.patch
 
     (fetchpatch {
