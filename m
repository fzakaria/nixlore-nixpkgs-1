From: "test" <lunaticare@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/12] fix
Date: Sat, 14 Dec 2024 17:34:17 +0000
Message-ID: <365221.patch.7c0544577888@nixpkgs.nixlore.dev>
In-Reply-To: <365221@nixpkgs.nixlore.dev>
References: <365221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365221/commits/7c05445778886a5641626e252df1fe1ec17da0bc
X-GitHub-Login: lunaticare
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gn/gnupg_2_5/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/gn/gnupg_2_5/package.nix b/pkgs/by-name/gn/gnupg_2_5/package.nix
index 062e4af9d626..e2b2af32bbe8 100644
--- a/pkgs/by-name/gn/gnupg_2_5/package.nix
+++ b/pkgs/by-name/gn/gnupg_2_5/package.nix
@@ -37,7 +37,7 @@ let
   oldPath = "../../../tools/security/gnupg";
 in
 stdenv.mkDerivation rec {
-  pname = "gnupg_2_5";
+  pname = "gnupg";
   version = "2.5.2";
 
   src = fetchurl {
