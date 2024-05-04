From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] criterion: add myself as maintainer
Date: Sat, 04 May 2024 03:15:52 +0000
Message-ID: <308951.patch.b128e4bb7315@nixpkgs.nixlore.dev>
In-Reply-To: <308951@nixpkgs.nixlore.dev>
References: <308951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308951/commits/b128e4bb7315ce302cac06581c511936f92ca5d9
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/criterion/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/libraries/criterion/default.nix b/pkgs/development/libraries/criterion/default.nix
index ea8f56affc9d..697708b969c1 100644
--- a/pkgs/development/libraries/criterion/default.nix
+++ b/pkgs/development/libraries/criterion/default.nix
@@ -72,6 +72,7 @@ in stdenv.mkDerivation rec {
     maintainers = with maintainers; [
       thesola10
       Yumasi
+      sigmanificient
     ];
     platforms = platforms.unix;
   };
