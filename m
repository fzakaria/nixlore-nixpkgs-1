From: =?utf-8?q?Luukas_P=C3=B6rtfors?= <lajp@iki.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] densify: add libnotify to path
Date: Fri, 04 Jul 2025 20:32:10 +0000
Message-ID: <422515.patch.99f32d8c0c61@nixpkgs.nixlore.dev>
In-Reply-To: <422515@nixpkgs.nixlore.dev>
References: <422515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422515/commits/99f32d8c0c6108fe2a95395d0bc1031581a530c6
X-GitHub-Login: lajp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/densify/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/de/densify/package.nix b/pkgs/by-name/de/densify/package.nix
index ecc05ae8e25b..5affbd4fc99f 100644
--- a/pkgs/by-name/de/densify/package.nix
+++ b/pkgs/by-name/de/densify/package.nix
@@ -8,6 +8,7 @@
   xorg,
   gnugrep,
   ghostscript,
+  libnotify,
 }:
 
 python3Packages.buildPythonApplication rec {
@@ -44,6 +45,7 @@ python3Packages.buildPythonApplication rec {
           ghostscript
           gnugrep
           xorg.xrandr
+          libnotify
         ]
       }"
     )
