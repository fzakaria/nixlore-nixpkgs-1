From: =?utf-8?q?Jos=C3=A9_Romildo?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] marwaita-darkcyan: 20.1 -> 20.2-unstable-2024-07-01
Date: Mon, 01 Jul 2024 12:46:17 +0000
Message-ID: <323798.patch.c197afdea6b6@nixpkgs.nixlore.dev>
In-Reply-To: <323798@nixpkgs.nixlore.dev>
References: <323798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323798/commits/c197afdea6b621265769d6ce543a9f3ee09c32b3
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/darkomarko42/marwaita-darkcyan/compare/20.1...ad837492a377909e0e84f090c740f0296d311797
---
 pkgs/by-name/ma/marwaita-darkcyan/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ma/marwaita-darkcyan/package.nix b/pkgs/by-name/ma/marwaita-darkcyan/package.nix
index 592c18e4e215..d031ad0b10b4 100644
--- a/pkgs/by-name/ma/marwaita-darkcyan/package.nix
+++ b/pkgs/by-name/ma/marwaita-darkcyan/package.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation rec {
   pname = "marwaita-darkcyan";
-  version = "20.1";
+  version = "20.2-unstable-2024-07-01";
 
   src = fetchFromGitHub {
     owner = "darkomarko42";
     repo = pname;
-    rev = version;
-    sha256 = "sha256-rEwSlLnDzW6iaPCf91mhL0PqycJAqm/ZmoRf35fl1RY=";
+    rev = "ad837492a377909e0e84f090c740f0296d311797";
+    hash = "sha256-1aCJEVh97Ze600zg8twwRQmoU7Z9tbvPG0Zl0HTyvA0=";
   };
 
   buildInputs = [
