From: "lucasew" <lucas59356@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] flet-client-flutter: fix build
Date: Sat, 08 Feb 2025 15:55:28 +0000
Message-ID: <380392.patch.b7ab2d9e191b@nixpkgs.nixlore.dev>
In-Reply-To: <380392@nixpkgs.nixlore.dev>
References: <380392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380392/commits/b7ab2d9e191b87c4bc0a63439792dfadbea17732
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: lucasew <lucas59356@gmail.com>
---
 pkgs/by-name/fl/flet-client-flutter/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fl/flet-client-flutter/package.nix b/pkgs/by-name/fl/flet-client-flutter/package.nix
index 9357a94e0fdf..07d894302091 100644
--- a/pkgs/by-name/fl/flet-client-flutter/package.nix
+++ b/pkgs/by-name/fl/flet-client-flutter/package.nix
@@ -1,7 +1,7 @@
 { lib
 , fetchFromGitHub
 , pkg-config
-, flutter324
+, flutter327
 , gst_all_1
 , libunwind
 , makeWrapper
@@ -17,7 +17,7 @@
 , fletTarget ? "linux"
 }:
 
-flutter324.buildFlutterApplication rec {
+flutter327.buildFlutterApplication rec {
   pname = "flet-client-flutter";
   version = "0.26.0";
 
