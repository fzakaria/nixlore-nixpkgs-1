From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] bfg-repo-cleaner: 1.14.0 -> 1.15.0
Date: Thu, 30 Jan 2025 14:41:20 +0000
Message-ID: <377995.patch.82d95f18fdcb@nixpkgs.nixlore.dev>
In-Reply-To: <377995@nixpkgs.nixlore.dev>
References: <377995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377995/commits/82d95f18fdcbde3640402db949125c0ba1a430a6
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/rtyley/bfg-repo-cleaner/compare/v1.14.0...v1.15.0
---
 pkgs/by-name/bf/bfg-repo-cleaner/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bf/bfg-repo-cleaner/package.nix b/pkgs/by-name/bf/bfg-repo-cleaner/package.nix
index f7b73362d43e..bf6c2ce7eafc 100644
--- a/pkgs/by-name/bf/bfg-repo-cleaner/package.nix
+++ b/pkgs/by-name/bf/bfg-repo-cleaner/package.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation rec {
   pname = "bfg-repo-cleaner";
-  version = "1.14.0";
+  version = "1.15.0";
 
   jarName = "bfg-${version}.jar";
 
   src = fetchurl {
     url = "mirror://maven/com/madgag/bfg/${version}/${jarName}";
-    hash = "sha256-GnXpOQVB9LVdnAElazYbgVweCiY+L7PQcrVcKRHq0Lc=";
+    hash = "sha256-3+KIWtwpFjeQk/AqgBgSAFNoVsmph78hxJLkUq3v73o=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
