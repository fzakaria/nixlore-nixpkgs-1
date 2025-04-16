From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] tuner: remove unused dependencies
Date: Wed, 16 Apr 2025 07:18:40 +0000
Message-ID: <399091.patch.ecada6f9eaa7@nixpkgs.nixlore.dev>
In-Reply-To: <399091@nixpkgs.nixlore.dev>
References: <399091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399091/commits/ecada6f9eaa73d4e6203acf5e716a0ec4eecd3ef
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

geoclue and geocode were removed upstream in https://github.com/louis77/tuner/commit/04b6e1a5dc8a141bc6b863b641ae8f92c0f46681
---
 pkgs/by-name/tu/tuner/package.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/by-name/tu/tuner/package.nix b/pkgs/by-name/tu/tuner/package.nix
index ce4dc34a82e2..5c3be6074447 100644
--- a/pkgs/by-name/tu/tuner/package.nix
+++ b/pkgs/by-name/tu/tuner/package.nix
@@ -12,8 +12,6 @@
   desktop-file-utils,
   libsoup_3,
   json-glib,
-  geoclue2,
-  geocode-glib,
   libgee,
   gtk3,
   pantheon,
@@ -45,8 +43,6 @@ stdenv.mkDerivation rec {
   buildInputs = [
     libsoup_3
     json-glib
-    geoclue2
-    geocode-glib
     libgee
     glib
     gtk3
