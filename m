From: "hulr" <hulr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnome-secrets: 9.6 -> 10.3
Date: Thu, 14 Nov 2024 22:53:22 +0000
Message-ID: <356025.patch.60ea1e34e590@nixpkgs.nixlore.dev>
In-Reply-To: <356025@nixpkgs.nixlore.dev>
References: <356025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356025/commits/60ea1e34e590b2e43696147f685e7c9864493c79
X-GitHub-Login: hulr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gn/gnome-secrets/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gn/gnome-secrets/package.nix b/pkgs/by-name/gn/gnome-secrets/package.nix
index cdf030b6e723..62f8fdf6f2c2 100644
--- a/pkgs/by-name/gn/gnome-secrets/package.nix
+++ b/pkgs/by-name/gn/gnome-secrets/package.nix
@@ -17,7 +17,7 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "gnome-secrets";
-  version = "9.6";
+  version = "10.3";
   format = "other";
 
   src = fetchFromGitLab {
@@ -25,7 +25,7 @@ python3Packages.buildPythonApplication rec {
     owner = "World";
     repo = "secrets";
     rev = version;
-    hash = "sha256-iF2AQYAwwIr/sCZUz1pdqEa74DH4y4Nts6aJj3mS2f4=";
+    hash = "sha256-UcTLngBVp5L8Y1LmBxoxPuH5Zag2YfHA2Y+ByPBkh8A=";
   };
 
   nativeBuildInputs = [
@@ -54,7 +54,7 @@ python3Packages.buildPythonApplication rec {
     pyotp
     validators
     yubico
-    zxcvbn
+    zxcvbn-rs-py
   ];
 
   # Prevent double wrapping, let the Python wrapper use the args in preFixup.
