From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jdt-language-server: pin jdk version to jdk17
Date: Wed, 20 Mar 2024 22:51:19 +0000
Message-ID: <297556.patch.b15e15f73ed3@nixpkgs.nixlore.dev>
In-Reply-To: <297556@nixpkgs.nixlore.dev>
References: <297556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297556/commits/b15e15f73ed3135ec061dc58a90e039a94ddf530
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jd/jdt-language-server/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/jd/jdt-language-server/package.nix b/pkgs/by-name/jd/jdt-language-server/package.nix
index 04376d201722..d09fd28b1e55 100644
--- a/pkgs/by-name/jd/jdt-language-server/package.nix
+++ b/pkgs/by-name/jd/jdt-language-server/package.nix
@@ -2,11 +2,12 @@
 , stdenv
 , fetchurl
 , python3
-, jdk
+, jdk17
 }:
 
 let
   timestamp = "202401111522";
+  jdk = jdk17;
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "jdt-language-server";
