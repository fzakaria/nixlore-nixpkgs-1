From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] altair: 8.2.3 -> 8.2.5
Date: Fri, 30 May 2025 13:34:15 +0000
Message-ID: <412348.patch.ee06a3a7bfa7@nixpkgs.nixlore.dev>
In-Reply-To: <412348@nixpkgs.nixlore.dev>
References: <412348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412348/commits/ee06a3a7bfa7c58dc6b5e526cf1c611f64b017a0
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/imolorhe/altair/compare/v8.2.3...v8.2.5
---
 pkgs/by-name/al/altair/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/al/altair/package.nix b/pkgs/by-name/al/altair/package.nix
index 074b78c145c0..e36add0cc407 100644
--- a/pkgs/by-name/al/altair/package.nix
+++ b/pkgs/by-name/al/altair/package.nix
@@ -7,11 +7,11 @@
 
 let
   pname = "altair";
-  version = "8.2.3";
+  version = "8.2.5";
 
   src = fetchurl {
     url = "https://github.com/imolorhe/altair/releases/download/v${version}/altair_${version}_x86_64_linux.AppImage";
-    sha256 = "sha256-oOtQbTKD9UY+aXPqphGHeaXWxMI0/+9q82QaiQSXvwA=";
+    sha256 = "sha256-P0CVJFafrsvWzDWyJZEds812m3yUDpo4eocysEIQqrw=";
   };
 
   appimageContents = appimageTools.extract { inherit pname version src; };
