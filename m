From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] evolution-data-server: drop unused pcre dependency
Date: Sat, 10 May 2025 19:55:20 +0000
Message-ID: <405971.patch.7c0a31fc19f2@nixpkgs.nixlore.dev>
In-Reply-To: <405971@nixpkgs.nixlore.dev>
References: <405971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405971/commits/7c0a31fc19f23ad3cf9cbc1fb4d633687c96bb33
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No occurences in upstream code, no references in git history or the build output.
---
 pkgs/by-name/ev/evolution-data-server/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/ev/evolution-data-server/package.nix b/pkgs/by-name/ev/evolution-data-server/package.nix
index a12e71bd042d..94a8bea2e331 100644
--- a/pkgs/by-name/ev/evolution-data-server/package.nix
+++ b/pkgs/by-name/ev/evolution-data-server/package.nix
@@ -24,7 +24,6 @@
   wrapGAppsHook3,
   glib-networking,
   gsettings-desktop-schemas,
-  pcre,
   vala,
   cmake,
   ninja,
@@ -102,7 +101,6 @@ stdenv.mkDerivation rec {
       openldap
       glib-networking
       libcanberra-gtk3
-      pcre
       libphonenumber
       libuuid
       boost
