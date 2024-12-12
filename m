From: "Toast" <39011842+toast003@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] handheld-daemon-ui: 3.3.0 -> 3.3.5
Date: Thu, 12 Dec 2024 10:26:52 +0000
Message-ID: <364541.patch.293b72232050@nixpkgs.nixlore.dev>
In-Reply-To: <364541@nixpkgs.nixlore.dev>
References: <364541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364541/commits/293b7223205003f0d0ad00de56c45c7aac16ca7a
X-GitHub-Login: toast003
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ha/handheld-daemon-ui/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ha/handheld-daemon-ui/package.nix b/pkgs/by-name/ha/handheld-daemon-ui/package.nix
index 998dee9077a1..2454a82642bb 100644
--- a/pkgs/by-name/ha/handheld-daemon-ui/package.nix
+++ b/pkgs/by-name/ha/handheld-daemon-ui/package.nix
@@ -5,11 +5,11 @@
 }:
 let
   pname = "handheld-daemon-ui";
-  version = "3.3.3";
+  version = "3.3.5";
 
   src = fetchurl {
     url = "https://github.com/hhd-dev/hhd-ui/releases/download/v${version}/hhd-ui.Appimage";
-    hash = "sha256-kHKY7ESj5qxIBOuuJEcmHUXIUG/aglVVtfunZ9b4ZDA=";
+    hash = "sha256-g8LB24WxpbsGDFHRI0c80m9XXZghKYiRyuRRoYvb34g=";
   };
   extractedFiles = appimageTools.extractType2 { inherit pname version src; };
 in
