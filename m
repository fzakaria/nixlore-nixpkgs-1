From: "Bogdan Burlacu" <bogdan.burlacu@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] glaze: 5.0.1 -> 5.1.0
Date: Sat, 29 Mar 2025 22:59:11 +0000
Message-ID: <394457.patch.e40d66943d82@nixpkgs.nixlore.dev>
In-Reply-To: <394457@nixpkgs.nixlore.dev>
References: <394457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394457/commits/e40d66943d8278b9c3664f57b098e2ed7ec269a0
X-GitHub-Login: foolnotion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gl/glaze/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gl/glaze/package.nix b/pkgs/by-name/gl/glaze/package.nix
index 453cdd80532c..5b35d78c7aeb 100644
--- a/pkgs/by-name/gl/glaze/package.nix
+++ b/pkgs/by-name/gl/glaze/package.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation (final: {
   pname = "glaze";
-  version = "5.0.1";
+  version = "5.1.0";
 
   src = fetchFromGitHub {
     owner = "stephenberry";
     repo = "glaze";
     rev = "v${final.version}";
-    hash = "sha256-9ru8T0xUmkKBg6rNg+myzU8bjqWkQGG2B0APPHjyAAE=";
+    hash = "sha256-0rBSByx9zNxiYWS9QI9IeJ111pgHAMC/FFHREas3LG8=";
   };
 
   nativeBuildInputs = [ cmake ];
