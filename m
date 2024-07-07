From: "hand7s" <117505144+s0me1newithhand7s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] edited package.nix
Date: Sun, 07 Jul 2024 09:08:44 +0000
Message-ID: <325215.patch.c669c27340af@nixpkgs.nixlore.dev>
In-Reply-To: <325215@nixpkgs.nixlore.dev>
References: <325215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325215/commits/c669c27340af8910b182fde329a12b3de5c8a5ac
X-GitHub-Login: s0me1newithhand7s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

bringed back fn2006/PollyMC
---
 pkgs/by-name/po/pollymc-unwrapped/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/po/pollymc-unwrapped/package.nix b/pkgs/by-name/po/pollymc-unwrapped/package.nix
index 3f993f0e3c6e..d63dc72d06c0 100644
--- a/pkgs/by-name/po/pollymc-unwrapped/package.nix
+++ b/pkgs/by-name/po/pollymc-unwrapped/package.nix
@@ -41,8 +41,8 @@ stdenv.mkDerivation (finalAttrs: {
   version = "8.0";
 
   src = fetchFromGitHub {
-    owner = "PollyMC";
-    repo = "fn2006";
+    owner = "fn2006";
+    repo = "PollyMC";
     url = "https://github.com/fn2006/PollyMC/";
     rev = finalAttrs.version;
     hash = "sha256-LwUDOniK8zSywg3ZZmq6xAMceFH/lk1rPAjEGPoCGEk=";
