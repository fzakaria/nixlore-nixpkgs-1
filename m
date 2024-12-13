From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ace: 7.0.11 -> 8.0.6
Date: Fri, 13 Dec 2024 05:05:22 +0000
Message-ID: <364797.patch.d1b7b704d4d8@nixpkgs.nixlore.dev>
In-Reply-To: <364797@nixpkgs.nixlore.dev>
References: <364797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364797/commits/d1b7b704d4d8d5af9fd144404edb05f2caeb04f7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ac/ace/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ac/ace/package.nix b/pkgs/by-name/ac/ace/package.nix
index 8cb204982dbd..e641761629c8 100644
--- a/pkgs/by-name/ac/ace/package.nix
+++ b/pkgs/by-name/ac/ace/package.nix
@@ -9,11 +9,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "ace";
-  version = "7.0.11";
+  version = "8.0.6";
 
   src = fetchurl {
     url = "https://download.dre.vanderbilt.edu/previous_versions/ACE-${finalAttrs.version}.tar.bz2";
-    sha256 = "sha256-r+LRiu/u1qMcbrjkSr8ErnemX6zvhgvc5cLWu8AQhww=";
+    sha256 = "sha256-TFywm6kc+R7obR7YPN6aHT5Kyh2kTdNySVE34slV7/A=";
   };
 
   enableParallelBuilding = true;
