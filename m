From: "Alberto Merino" <amerinor01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] Update station version
Date: Fri, 03 Nov 2023 22:25:50 +0000
Message-ID: <265341.patch.96a46a06f6f4@nixpkgs.nixlore.dev>
In-Reply-To: <265341@nixpkgs.nixlore.dev>
References: <265341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265341/commits/96a46a06f6f4288c7246eb2a907775b9d5bb2f49
X-GitHub-Login: amerinor01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/station/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/networking/station/default.nix b/pkgs/applications/networking/station/default.nix
index 9160568ee483..4533d8647cf9 100644
--- a/pkgs/applications/networking/station/default.nix
+++ b/pkgs/applications/networking/station/default.nix
@@ -1,13 +1,13 @@
 { appimageTools, fetchurl, lib }:
-
 let
   pname = "station";
-  version = "1.52.2";
+  version = "v2.5.0";
+  arch = "x86_64";
   name = "${pname}-${version}";
 
   src = fetchurl {
-    url = "https://github.com/getstation/desktop-app-releases/releases/download/${version}/Station-${version}-x86_64.AppImage";
-    sha256 = "0lhiwvnf94is9klvzrqv2wri53gj8nms9lg2678bs4y58pvjxwid";
+    url = "https://github.com/getstation/desktop-app-releases/releases/download/${version}/Station-${arch}.AppImage";
+    sha256 = "72fdb91171712078596faada28135d2ead6cad63780596085d0f5c1b32ee4c1c";
   };
 
   appimageContents = appimageTools.extractType2 {
