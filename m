From: =?utf-8?q?Jos=C3=A9_Romildo?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] marwaita-manjaro: 17.0 -> 20.1
Date: Sun, 30 Jun 2024 01:51:02 +0000
Message-ID: <323507.patch.adf95af0c5a2@nixpkgs.nixlore.dev>
In-Reply-To: <323507@nixpkgs.nixlore.dev>
References: <323507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323507/commits/adf95af0c5a2ddcf2998cb4654ae8d2f9a7de945
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/darkomarko42/marwaita-manjaro/compare/17.0...20.1
---
 pkgs/by-name/ma/marwaita-manjaro/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ma/marwaita-manjaro/package.nix b/pkgs/by-name/ma/marwaita-manjaro/package.nix
index c87e27b988c4..1e68a035b586 100644
--- a/pkgs/by-name/ma/marwaita-manjaro/package.nix
+++ b/pkgs/by-name/ma/marwaita-manjaro/package.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation rec {
   pname = "marwaita-manjaro";
-  version = "17.0";
+  version = "20.1";
 
   src = fetchFromGitHub {
     owner = "darkomarko42";
     repo = pname;
     rev = version;
-    sha256 = "sha256-lNHzO5wxAFL1axLlxefXyJue0Zu6bM53AUNm74IE4y8=";
+    hash = "sha256-rEwSlLnDzW6iaPCf91mhL0PqycJAqm/ZmoRf35fl1RY=";
   };
 
   buildInputs = [
