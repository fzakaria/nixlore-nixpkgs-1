From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sasquatch-v4be: 4.5.1-4 -> 4.5.1-5
Date: Tue, 11 Feb 2025 15:36:44 +0000
Message-ID: <381199.patch.446a33733605@nixpkgs.nixlore.dev>
In-Reply-To: <381199@nixpkgs.nixlore.dev>
References: <381199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381199/commits/446a33733605c3dc8f627f4e5de11a7b62e64b15
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sa/sasquatch/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sa/sasquatch/package.nix b/pkgs/by-name/sa/sasquatch/package.nix
index 678812819eb5..fba9da9c1dbb 100644
--- a/pkgs/by-name/sa/sasquatch/package.nix
+++ b/pkgs/by-name/sa/sasquatch/package.nix
@@ -14,13 +14,13 @@
 let
   drv = stdenv.mkDerivation (finalAttrs: {
     pname = "sasquatch";
-    version = "4.5.1-4";
+    version = "4.5.1-5";
 
     src = fetchFromGitHub {
       owner = "onekey-sec";
       repo = "sasquatch";
       rev = "sasquatch-v${finalAttrs.version}";
-      hash = "sha256-0itva+j5WMKvueiUaO253UQ1S6W29xgtFvV4i3yvMtU=";
+      hash = "sha256-4Mltt0yFt4oh9hsrHL8/ch5n7nZYiXIJ1UgLktPvlKQ=";
     };
 
     patches = lib.optional stdenv.hostPlatform.isDarwin ./darwin.patch;
