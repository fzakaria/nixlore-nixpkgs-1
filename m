From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] sx: nixpkgs-rfc-style formatting
Date: Sat, 10 Aug 2024 12:58:35 +0000
Message-ID: <333678.patch.0d08b8900d33@nixpkgs.nixlore.dev>
In-Reply-To: <333678@nixpkgs.nixlore.dev>
References: <333678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333678/commits/0d08b8900d33b83194d0ede4b41bbf04b3ebeb2a
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sx/sx/package.nix | 16 ++++++++++------
 1 file changed, 10 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/sx/sx/package.nix b/pkgs/by-name/sx/sx/package.nix
index 2e72d38d040d..c0c9201b7a11 100644
--- a/pkgs/by-name/sx/sx/package.nix
+++ b/pkgs/by-name/sx/sx/package.nix
@@ -1,8 +1,9 @@
-{ lib
-, stdenvNoCC
-, fetchFromGitHub
-, patsh
-, xorg
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+  patsh,
+  xorg,
 }:
 
 stdenvNoCC.mkDerivation rec {
@@ -34,7 +35,10 @@ stdenvNoCC.mkDerivation rec {
     homepage = "https://github.com/earnestly/sx";
     license = licenses.mit;
     mainProgram = "sx";
-    maintainers = with maintainers; [ figsoda thiagokokada ];
+    maintainers = with maintainers; [
+      figsoda
+      thiagokokada
+    ];
     platforms = platforms.linux;
   };
 }
