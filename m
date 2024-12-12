From: "Toast" <39011842+toast003@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] handheld-daemon-ui: 3.3.0 -> 3.3.3
Date: Thu, 12 Dec 2024 10:26:50 +0000
Message-ID: <364541.patch.5fc7583a167b@nixpkgs.nixlore.dev>
In-Reply-To: <364541@nixpkgs.nixlore.dev>
References: <364541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364541/commits/5fc7583a167bd7710a1857ad485a9f03a8a79ede
X-GitHub-Login: toast003
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ha/handheld-daemon-ui/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ha/handheld-daemon-ui/package.nix b/pkgs/by-name/ha/handheld-daemon-ui/package.nix
index 28ebc6cb1a1e..998dee9077a1 100644
--- a/pkgs/by-name/ha/handheld-daemon-ui/package.nix
+++ b/pkgs/by-name/ha/handheld-daemon-ui/package.nix
@@ -5,11 +5,11 @@
 }:
 let
   pname = "handheld-daemon-ui";
-  version = "3.3.0";
+  version = "3.3.3";
 
   src = fetchurl {
     url = "https://github.com/hhd-dev/hhd-ui/releases/download/v${version}/hhd-ui.Appimage";
-    hash = "sha256-Fc2MwZoy1CKiWvh/Z1P0OnfkyWy4aT6I1aIY8gEf69U=";
+    hash = "sha256-kHKY7ESj5qxIBOuuJEcmHUXIUG/aglVVtfunZ9b4ZDA=";
   };
   extractedFiles = appimageTools.extractType2 { inherit pname version src; };
 in
