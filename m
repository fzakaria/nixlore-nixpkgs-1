From: "Georg Haas" <hax404foogit@hax404.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mediawiki: 1.40.2 -> 1.40.3
Date: Fri, 29 Mar 2024 20:49:46 +0000
Message-ID: <300083.patch.163c6facfffd@nixpkgs.nixlore.dev>
In-Reply-To: <300083@nixpkgs.nixlore.dev>
References: <300083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300083/commits/163c6facfffdcc5ff0ef5e38abc9e1a1978d8816
X-GitHub-Login: hax404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Security and maintenance release. https://phabricator.wikimedia.org/source/mediawiki/browse/REL1_40/RELEASE-NOTES-1.40

https://phabricator.wikimedia.org/T355538
https://phabricator.wikimedia.org/T357760
---
 pkgs/servers/web-apps/mediawiki/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/web-apps/mediawiki/default.nix b/pkgs/servers/web-apps/mediawiki/default.nix
index 7bda9de4380d..1b1181bf94b4 100644
--- a/pkgs/servers/web-apps/mediawiki/default.nix
+++ b/pkgs/servers/web-apps/mediawiki/default.nix
@@ -2,11 +2,11 @@
 
 stdenvNoCC.mkDerivation rec {
   pname = "mediawiki";
-  version = "1.40.2";
+  version = "1.40.3";
 
   src = fetchurl {
     url = "https://releases.wikimedia.org/mediawiki/${lib.versions.majorMinor version}/mediawiki-${version}.tar.gz";
-    hash = "sha256-4bqVvUlpOaR7K3PFnFryZa24xxW2OI5yOI3c3wnFJKU=";
+    hash = "sha256-V+4X7+fVtZ5QV36wfbNQ53RH7WSVYzeFpxDkChTDdjQ=";
   };
 
   postPatch = ''
