From: "Alberto Merino" <amerinor01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] station: 1.52.2 -> 2.5.0
Date: Fri, 03 Nov 2023 22:25:51 +0000
Message-ID: <265341.patch.97ec50d390cd@nixpkgs.nixlore.dev>
In-Reply-To: <265341@nixpkgs.nixlore.dev>
References: <265341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265341/commits/97ec50d390cdf46fb39b9030694caa449ec74c07
X-GitHub-Login: amerinor01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/station/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/networking/station/default.nix b/pkgs/applications/networking/station/default.nix
index 4533d8647cf9..fc42c2f0c50f 100644
--- a/pkgs/applications/networking/station/default.nix
+++ b/pkgs/applications/networking/station/default.nix
@@ -1,13 +1,13 @@
 { appimageTools, fetchurl, lib }:
+
 let
   pname = "station";
-  version = "v2.5.0";
-  arch = "x86_64";
+  version = "2.5.0";
   name = "${pname}-${version}";
 
   src = fetchurl {
-    url = "https://github.com/getstation/desktop-app-releases/releases/download/${version}/Station-${arch}.AppImage";
-    sha256 = "72fdb91171712078596faada28135d2ead6cad63780596085d0f5c1b32ee4c1c";
+    url = "https://github.com/getstation/desktop-app-releases/releases/download/v${version}/Station-x86_64.AppImage";
+    hash = "sha256-cv25EXFxIHhZb6raKBNdLq1srWN4BZYIXQ9cGzLuTBw=";
   };
 
   appimageContents = appimageTools.extractType2 {
