From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mediawiki: 1.39.4 -> 1.39.5
Date: Sun, 22 Oct 2023 09:59:58 +0000
Message-ID: <262708.patch.6d9c7a551fff@nixpkgs.nixlore.dev>
In-Reply-To: <262708@nixpkgs.nixlore.dev>
References: <262708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262708/commits/6d9c7a551fff108fad6b6207d9f1d781422fcbc1
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes CVE-2023-45363, CVE-2023-45364, CVE-2023-45359, CVE-2023-45361, CVE-2023-45360, CVE-2023-45362 and CVE-2023-3550.

Changes:
https://www.mediawiki.org/wiki/Release_notes/1.39#MediaWiki_1.39.5
---
 pkgs/servers/web-apps/mediawiki/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/web-apps/mediawiki/default.nix b/pkgs/servers/web-apps/mediawiki/default.nix
index 9b57c6fcebff..63fd5d83d5f8 100644
--- a/pkgs/servers/web-apps/mediawiki/default.nix
+++ b/pkgs/servers/web-apps/mediawiki/default.nix
@@ -2,11 +2,11 @@
 
 stdenv.mkDerivation rec {
   pname = "mediawiki";
-  version = "1.39.4";
+  version = "1.39.5";
 
   src = fetchurl {
     url = "https://releases.wikimedia.org/mediawiki/${lib.versions.majorMinor version}/mediawiki-${version}.tar.gz";
-    hash = "sha256-nZW3xokAQ42H8BGRt8ZRJlm5KaBr9n8IqFjsLVEj4/U=";
+    hash = "sha256-eFsJxBhRRPmvRnjFi1nzEv3zhyyveC/n2IFkkth+05w=";
   };
 
   postPatch = ''
