From: "transcaffeine" <transcaffeine@finally.coffee>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] keycloak: 26.1.4 -> 26.2.0
Date: Sat, 12 Apr 2025 09:45:15 +0000
Message-ID: <398102.patch.b4b6a19fdfb4@nixpkgs.nixlore.dev>
In-Reply-To: <398102@nixpkgs.nixlore.dev>
References: <398102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398102/commits/b4b6a19fdfb4aad938b2378b3835ddc3a44400c7
X-GitHub-Login: transcaffeine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release notes:
- https://github.com/keycloak/keycloak/releases/tag/26.1.5
- https://github.com/keycloak/keycloak/releases/tag/26.2.0
Full changelog: https://github.com/keycloak/keycloak/compare/26.1.4...26.2.0
---
 pkgs/by-name/ke/keycloak/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ke/keycloak/package.nix b/pkgs/by-name/ke/keycloak/package.nix
index 27b2790a7d8f..607f5840078a 100644
--- a/pkgs/by-name/ke/keycloak/package.nix
+++ b/pkgs/by-name/ke/keycloak/package.nix
@@ -24,11 +24,11 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "keycloak";
-  version = "26.1.4";
+  version = "26.2.0";
 
   src = fetchzip {
     url = "https://github.com/keycloak/keycloak/releases/download/${version}/keycloak-${version}.zip";
-    hash = "sha256-pYUiTVJRoUTXfFv7B2Oi+0xofMf5yjhNsqTnV8ehAlU=";
+    hash = "sha256-MbasbvWzmPRBTgMz6+q3jkFINJCt6MRD5pjC+3lrBEc=";
   };
 
   nativeBuildInputs = [
