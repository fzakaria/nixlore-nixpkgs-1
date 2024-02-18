From: "Harsh Thakur" <harshthakur9030@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] go: 1.21.5 -> 1.21.6 Changelog: https://go.dev/doc/devel/release#go1.21
Date: Sun, 18 Feb 2024 05:19:12 +0000
Message-ID: <289662.patch.8f99c3dabd0a@nixpkgs.nixlore.dev>
In-Reply-To: <289662@nixpkgs.nixlore.dev>
References: <289662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289662/commits/8f99c3dabd0ad623403fa936881a60ec8b01a987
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
