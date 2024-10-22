From: "Chuang Zhu" <git@chuang.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] clapper: add gtuber support
Date: Tue, 22 Oct 2024 12:02:14 +0000
Message-ID: <350471.patch.b2e53587fb76@nixpkgs.nixlore.dev>
In-Reply-To: <350471@nixpkgs.nixlore.dev>
References: <350471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350471/commits/b2e53587fb76d5ca18291a91c007b9f1402cd79c
X-GitHub-Login: chuangzhu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/clapper/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/applications/video/clapper/default.nix b/pkgs/applications/video/clapper/default.nix
index dfdcacc3b318..d33f1d276081 100644
--- a/pkgs/applications/video/clapper/default.nix
+++ b/pkgs/applications/video/clapper/default.nix
@@ -17,6 +17,8 @@
 , vala
 , cmake
 , libmicrodns
+, gtuber
+, glib-networking
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -49,6 +51,8 @@ stdenv.mkDerivation (finalAttrs: {
     gst_all_1.gst-plugins-good
     gst_all_1.gst-plugins-bad
     gst_all_1.gst-plugins-ugly
+    gtuber
+    glib-networking # for TLS support
     gtk4
     libGL
     libadwaita
