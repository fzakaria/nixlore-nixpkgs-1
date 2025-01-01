From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] gmic-qt: 3.4.2 -> 3.5.0
Date: Wed, 01 Jan 2025 01:24:41 +0000
Message-ID: <369824.patch.ae531a2b6b4e@nixpkgs.nixlore.dev>
In-Reply-To: <369824@nixpkgs.nixlore.dev>
References: <369824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369824/commits/ae531a2b6b4e897528b42a2e59ad05a4d2bfedd9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gm/gmic-qt/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gm/gmic-qt/package.nix b/pkgs/by-name/gm/gmic-qt/package.nix
index c22d819e2290..4a07ba02bcef 100644
--- a/pkgs/by-name/gm/gmic-qt/package.nix
+++ b/pkgs/by-name/gm/gmic-qt/package.nix
@@ -50,13 +50,13 @@ assert lib.assertMsg (builtins.all (d: d != null)
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "gmic-qt${lib.optionalString (variant != "standalone") "-${variant}"}";
-  version = "3.4.2";
+  version = "3.5.0";
 
   src = fetchFromGitHub {
-    owner = "c-koi";
+    owner = "GreycLab";
     repo = "gmic-qt";
     rev = "v.${finalAttrs.version}";
-    hash = "sha256-fM6dBxBC2b1/v+rfiP//QaAcTJmMtYPn4OUNwVqKhYk=";
+    hash = "sha256-1fav1O75HBC7ySBgybn4goLFkX6HFbwRHARncfbkaoM=";
   };
 
   nativeBuildInputs = [
