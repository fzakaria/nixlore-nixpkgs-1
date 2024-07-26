From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.graph-tool: 2.72 -> 2.74
Date: Fri, 26 Jul 2024 12:41:36 +0000
Message-ID: <330163.patch.58c0a31ae2e0@nixpkgs.nixlore.dev>
In-Reply-To: <330163@nixpkgs.nixlore.dev>
References: <330163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330163/commits/58c0a31ae2e0bea3cf7c186728931481b4baf960
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/graph-tool/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/graph-tool/default.nix b/pkgs/development/python-modules/graph-tool/default.nix
index b3792237f2d5..3dbe674de8f6 100644
--- a/pkgs/development/python-modules/graph-tool/default.nix
+++ b/pkgs/development/python-modules/graph-tool/default.nix
@@ -34,12 +34,12 @@ let
 in
 buildPythonPackage rec {
   pname = "graph-tool";
-  version = "2.72";
+  version = "2.74";
   format = "other";
 
   src = fetchurl {
     url = "https://downloads.skewed.de/graph-tool/graph-tool-${version}.tar.bz2";
-    hash = "sha256-fInEzyauJPTjOU4XAR0TkIDbpAjli+rpzH++iztunHQ=";
+    hash = "sha256-7RmkXAUGY9NC4LKPzJhdUTkI6lc9hslAp5B5ANPgKm4=";
   };
 
   # Remove error messages about tput during build process without adding ncurses,
