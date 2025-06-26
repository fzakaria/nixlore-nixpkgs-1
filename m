From: "Amadej Kastelic" <amadejkastelic7@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] deepin-anything: 6.1.9 -> 6.2.10
Date: Thu, 26 Jun 2025 01:43:02 +0000
Message-ID: <420089.patch.5d2b1ee4620e@nixpkgs.nixlore.dev>
In-Reply-To: <420089@nixpkgs.nixlore.dev>
References: <420089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420089/commits/5d2b1ee4620e1c59b71e2487a8ac66e505f631b0
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit ecd753598008dbc4997d89bea47d6142f654fc93)
---
 pkgs/desktops/deepin/tools/deepin-anything/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/desktops/deepin/tools/deepin-anything/default.nix b/pkgs/desktops/deepin/tools/deepin-anything/default.nix
index 80e719686f0c..0e0bdb7ffa4e 100644
--- a/pkgs/desktops/deepin/tools/deepin-anything/default.nix
+++ b/pkgs/desktops/deepin/tools/deepin-anything/default.nix
@@ -14,13 +14,13 @@
 
 stdenv.mkDerivation rec {
   pname = "deepin-anything";
-  version = "6.1.9";
+  version = "6.2.10";
 
   src = fetchFromGitHub {
     owner = "linuxdeepin";
     repo = "deepin-anything";
     rev = version;
-    hash = "sha256-OYPsUXMjuU6gG+EzyYl640+2/59n8D5V906CVGwn6Bo=";
+    hash = "sha256-eGel+pLAYHYkPXQxzTz+lMPSlgNiDFAev2bzGjj4ZFw=";
   };
 
   postPatch = ''
@@ -41,6 +41,7 @@ stdenv.mkDerivation rec {
     udisks2-qt5
     util-linux
     libnl
+    libsForQt5.polkit-qt
     glib
     pcre
   ];
