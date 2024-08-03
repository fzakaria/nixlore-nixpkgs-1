From: "Stephen Stubbs" <stephen.stubbs@vanqor.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zotero-beta: 7.0.0-83 -> 7.0.0-111
Date: Sat, 03 Aug 2024 18:02:44 +0000
Message-ID: <332039.patch.2a4d620d6b62@nixpkgs.nixlore.dev>
In-Reply-To: <332039@nixpkgs.nixlore.dev>
References: <332039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332039/commits/2a4d620d6b6213fb17921e6a8acf60027c226ab7
X-GitHub-Login: stephenstubbs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zo/zotero-beta/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/zo/zotero-beta/package.nix b/pkgs/by-name/zo/zotero-beta/package.nix
index 2aca01589119..e8da30471190 100644
--- a/pkgs/by-name/zo/zotero-beta/package.nix
+++ b/pkgs/by-name/zo/zotero-beta/package.nix
@@ -19,7 +19,7 @@
 
 stdenv.mkDerivation rec {
   pname = "zotero";
-  version = "7.0.0-beta.83+066eda731";
+  version = "7.0.0-beta.111+b4f6c050e";
 
   src =
     let
@@ -27,7 +27,7 @@ stdenv.mkDerivation rec {
     in
     fetchurl {
       url = "https://download.zotero.org/client/beta/${escapedVersion}/Zotero-${escapedVersion}_linux-x86_64.tar.bz2";
-      hash = "sha256-wqew12/Icv4XS+IJRVcf1Rh/ipqBhe8QGkP8ErfS4J0=";
+      hash = "sha256-pZsmS4gKCT8UAjz9IJg5C7n4kk7bWT/7H5ONF20CzPM=";
     };
 
   dontPatchELF = true;
