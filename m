From: "Brian Napolitano" <25256195+bnapolitano@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] Update digiKam
Date: Fri, 03 May 2024 04:32:33 +0000
Message-ID: <308709.patch.45b42d23b0d0@nixpkgs.nixlore.dev>
In-Reply-To: <308709@nixpkgs.nixlore.dev>
References: <308709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308709/commits/45b42d23b0d0d2e20656440cd16c76726d3b7f26
X-GitHub-Login: bnapolitano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update digiKam from 8.2.0 to 8.3.0
---
 pkgs/by-name/di/digikam/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/di/digikam/package.nix b/pkgs/by-name/di/digikam/package.nix
index 01659a65173e..2efd6738969a 100644
--- a/pkgs/by-name/di/digikam/package.nix
+++ b/pkgs/by-name/di/digikam/package.nix
@@ -37,11 +37,11 @@
 
 stdenv.mkDerivation rec {
   pname   = "digikam";
-  version = "8.2.0";
+  version = "8.3.0";
 
   src = fetchurl {
-    url = "mirror://kde/stable/${pname}/${version}/digiKam-${version}.tar.xz";
-    hash = "sha256-L3/LVZsSPtnsrlpa729FYO7l9JIG2dF0beyatsj7OL8=";
+    url = "mirror://kde/stable/${pname}/${version}/digiKam-${version}-1.tar.xz";
+    hash = "sha256-BbFF/38vIAX6IbxXnBUqsjyBkbZ4/ylEyPBAbWud5tg=";
   };
 
   strictDeps = true;
