From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] cask: 0.8.8 -> 0.9.0
Date: Wed, 28 Feb 2024 02:17:15 +0000
Message-ID: <291970.patch.929254c1f720@nixpkgs.nixlore.dev>
In-Reply-To: <291970@nixpkgs.nixlore.dev>
References: <291970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291970/commits/929254c1f720e524cffa299eae3827ed0840ec20
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cask/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ca/cask/package.nix b/pkgs/by-name/ca/cask/package.nix
index 8d15644c1c5a..e95beee9d0d6 100644
--- a/pkgs/by-name/ca/cask/package.nix
+++ b/pkgs/by-name/ca/cask/package.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "cask";
-  version = "0.8.8";
+  version = "0.9.0";
 
   src = fetchFromGitHub {
     owner = "cask";
     repo = "cask";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-TlReq5sLVJj+pXmJSnepKQkNEWVhnh30iq4egM1HJMU=";
+    hash = "sha256-91rJFsp2SLk/JY+v6G5JmXH5bg9QnT+qhI8ccNJlI4A=";
   };
 
   nativeBuildInputs = [
