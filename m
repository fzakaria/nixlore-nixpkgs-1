From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mujs: 1.3.5 -> 1.3.6
Date: Sun, 02 Feb 2025 06:12:59 +0000
Message-ID: <378743.patch.65bb3bc8656f@nixpkgs.nixlore.dev>
In-Reply-To: <378743@nixpkgs.nixlore.dev>
References: <378743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378743/commits/65bb3bc8656f058fbc20a92e9a4b90003695559d
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes: https://github.com/ccxvii/mujs/compare/1.3.5...1.3.6
---
 pkgs/by-name/mu/mujs/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mu/mujs/package.nix b/pkgs/by-name/mu/mujs/package.nix
index 78252d6844de..de4b1a95d504 100644
--- a/pkgs/by-name/mu/mujs/package.nix
+++ b/pkgs/by-name/mu/mujs/package.nix
@@ -9,11 +9,11 @@
 
 stdenv.mkDerivation rec {
   pname = "mujs";
-  version = "1.3.5";
+  version = "1.3.6";
 
   src = fetchurl {
     url = "https://mujs.com/downloads/mujs-${version}.tar.gz";
-    hash = "sha256-eKMRrkIkQAd0ywnvW6omM8JpcVE/i5MdMiSg64WxPgs=";
+    hash = "sha256-fPOl5iLP9BkD7/8DNFGPyUrwYyVnUsOLpGGKUZHkTxg=";
   };
 
   buildInputs = [ readline ];
