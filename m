From: "lucasew" <lucas59356@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/11] flet-client-flutter: pin to flutter 3.24
Date: Fri, 27 Dec 2024 17:59:19 +0000
Message-ID: <368599.patch.9de4e7513f4d@nixpkgs.nixlore.dev>
In-Reply-To: <368599@nixpkgs.nixlore.dev>
References: <368599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368599/commits/9de4e7513f4d400253be99a9a7913adea1990e9b
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: lucasew <lucas59356@gmail.com>
---
 pkgs/by-name/fl/flet-client-flutter/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fl/flet-client-flutter/package.nix b/pkgs/by-name/fl/flet-client-flutter/package.nix
index 640c4f0846f8..0ec5001449a9 100644
--- a/pkgs/by-name/fl/flet-client-flutter/package.nix
+++ b/pkgs/by-name/fl/flet-client-flutter/package.nix
@@ -1,7 +1,7 @@
 { lib
 , fetchFromGitHub
 , pkg-config
-, flutter
+, flutter324
 , gst_all_1
 , libunwind
 , makeWrapper
@@ -17,7 +17,7 @@
 , fletTarget ? "linux"
 }:
 
-flutter.buildFlutterApplication rec {
+flutter324.buildFlutterApplication rec {
   pname = "flet-client-flutter";
   version = "0.25.2";
 
