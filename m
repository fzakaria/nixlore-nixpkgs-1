From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/by-name/ke/keyguard/package.nix
Date: Sat, 28 Sep 2024 06:43:05 +0000
Message-ID: <345032.patch.b1153d37e246@nixpkgs.nixlore.dev>
In-Reply-To: <345032@nixpkgs.nixlore.dev>
References: <345032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345032/commits/b1153d37e246045c742943b05e998c925d109464
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ke/keyguard/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/ke/keyguard/package.nix b/pkgs/by-name/ke/keyguard/package.nix
index e2360ba738f3..60e063fddfc9 100644
--- a/pkgs/by-name/ke/keyguard/package.nix
+++ b/pkgs/by-name/ke/keyguard/package.nix
@@ -24,7 +24,6 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "keyguard";
-
   version = "1.6.0";
 
   src = fetchFromGitHub {
