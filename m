From: "Harsh Thakur" <harshthakur9030@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] go: 1.21.5 -> 1.21.6 Changelog: https://go.dev/doc/devel/release#go1.21
Date: Sun, 18 Feb 2024 06:01:09 +0000
Message-ID: <289666.patch.82e70f0c1b57@nixpkgs.nixlore.dev>
In-Reply-To: <289666@nixpkgs.nixlore.dev>
References: <289666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289666/commits/82e70f0c1b57945e05efac62e2d52a301fe37413
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Harsh Thakur <harshthakur9030@gmail.com>
(cherry picked from commit 1332fa0d74e3b403d8540640cb185203e5994ec4)
---
 pkgs/development/compilers/go/1.21.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/go/1.21.nix b/pkgs/development/compilers/go/1.21.nix
index 715050cc0a73..7355503437bb 100644
--- a/pkgs/development/compilers/go/1.21.nix
+++ b/pkgs/development/compilers/go/1.21.nix
@@ -46,11 +46,11 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "go";
-  version = "1.21.5";
+  version = "1.21.6";
 
   src = fetchurl {
     url = "https://go.dev/dl/go${finalAttrs.version}.src.tar.gz";
-    hash = "sha256-KFy730tubmLtWPNw8/bYwwgl1uVsWFPGbTwjvNsJ2xk=";
+    hash = "sha256-Ekkmpi5F942qu67bnAEdl2MxhqM8I4/8HiUyDAIEYkg=";
   };
 
   strictDeps = true;
