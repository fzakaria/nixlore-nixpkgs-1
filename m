From: "lucasew" <lucas59356@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nextcloud-client: add libsysprof-capture to dependencies as asked by the build system
Date: Sat, 28 Dec 2024 20:09:29 +0000
Message-ID: <368914.patch.45326182fd9e@nixpkgs.nixlore.dev>
In-Reply-To: <368914@nixpkgs.nixlore.dev>
References: <368914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368914/commits/45326182fd9ee391fc470474340b5dd1c01894cf
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: lucasew <lucas59356@gmail.com>
---
 pkgs/by-name/ne/nextcloud-client/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ne/nextcloud-client/package.nix b/pkgs/by-name/ne/nextcloud-client/package.nix
index 3e68ff0a8cd1..58b8c585037c 100644
--- a/pkgs/by-name/ne/nextcloud-client/package.nix
+++ b/pkgs/by-name/ne/nextcloud-client/package.nix
@@ -15,6 +15,7 @@
 , sphinx
 , sqlite
 , xdg-utils
+, libsysprof-capture
 }:
 
 qt6Packages.stdenv.mkDerivation rec {
@@ -66,6 +67,7 @@ qt6Packages.stdenv.mkDerivation rec {
     qt6Packages.qtwebsockets
     qt6Packages.qtwayland
     sqlite
+    libsysprof-capture
   ];
 
   qtWrapperArgs = [
