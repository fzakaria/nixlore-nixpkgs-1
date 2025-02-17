From: "Patrick" <patrick@failmail.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] oranda: fix build by pinning tailwind version
Date: Mon, 17 Feb 2025 21:10:46 +0000
Message-ID: <382937.patch.ef0ed07973a5@nixpkgs.nixlore.dev>
In-Reply-To: <382937@nixpkgs.nixlore.dev>
References: <382937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382937/commits/ef0ed07973a5cf60c04d6eac15e32de53da7e9e6
X-GitHub-Login: PatrickDaG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/or/oranda/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/or/oranda/package.nix b/pkgs/by-name/or/oranda/package.nix
index 5cf56cc1bf9c..40b97fe5360f 100644
--- a/pkgs/by-name/or/oranda/package.nix
+++ b/pkgs/by-name/or/oranda/package.nix
@@ -3,7 +3,7 @@
   rustPlatform,
   fetchFromGitHub,
   pkg-config,
-  tailwindcss,
+  tailwindcss_3,
   oniguruma,
   stdenv,
   darwin,
@@ -25,7 +25,7 @@ rustPlatform.buildRustPackage rec {
 
   nativeBuildInputs = [
     pkg-config
-    tailwindcss
+    tailwindcss_3
   ];
 
   buildInputs =
