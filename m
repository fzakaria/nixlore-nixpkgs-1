From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] fwts: unpin gnumake42
Date: Sat, 25 Jan 2025 10:34:29 +0000
Message-ID: <376645.patch.3045853cb07f@nixpkgs.nixlore.dev>
In-Reply-To: <376645@nixpkgs.nixlore.dev>
References: <376645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376645/commits/3045853cb07f039c9ad9bfa0c7461f18426fd3c1
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/fwts/default.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/os-specific/linux/fwts/default.nix b/pkgs/os-specific/linux/fwts/default.nix
index 515669921d70..6fd7dc8e99d1 100644
--- a/pkgs/os-specific/linux/fwts/default.nix
+++ b/pkgs/os-specific/linux/fwts/default.nix
@@ -4,7 +4,6 @@
   fetchzip,
   autoreconfHook,
   pkg-config,
-  gnumake42,
   glib,
   pcre,
   json_c,
@@ -27,11 +26,9 @@ stdenv.mkDerivation rec {
     stripRoot = false;
   };
 
-  # fails with make 4.4
   nativeBuildInputs = [
     autoreconfHook
     pkg-config
-    gnumake42
   ];
 
   buildInputs = [
