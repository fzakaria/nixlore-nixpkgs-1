From: "jon" <jon.garmilla.dev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] v2ray-domain-list-community: 20261210040053 -> 20261212083538
Date: Sat, 12 Dec 2026 10:57:13 +0000
Message-ID: <601241.patch.eb29c119413f@nixpkgs.nixlore.dev>
In-Reply-To: <601241@nixpkgs.nixlore.dev>
References: <601241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601241/commits/eb29c119413f2cf79d57df0c8365c9ee7bf690ed
X-GitHub-Login: jon-garmilla-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/v2fly/domain-list-community/compare/20261210040053...20261212083538
---
 pkgs/by-name/v2/v2ray-domain-list-community/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/v2/v2ray-domain-list-community/package.nix b/pkgs/by-name/v2/v2ray-domain-list-community/package.nix
index b56925c596bf..e0cdb811f11d 100644
--- a/pkgs/by-name/v2/v2ray-domain-list-community/package.nix
+++ b/pkgs/by-name/v2/v2ray-domain-list-community/package.nix
@@ -9,12 +9,12 @@
 let
   generator = pkgsBuildBuild.buildGoModule rec {
     pname = "v2ray-domain-list-community";
-    version = "20261210040053";
+    version = "20261212083538";
     src = fetchFromGitHub {
       owner = "v2fly";
       repo = "domain-list-community";
       rev = version;
-      hash = "sha256-4bMrM9v4KIKomkNFwGM5JoJGdKB/8/X+Kb2eM6MMv2I=";
+      hash = "sha256-GjyGmmZgaBINC/8mNL1td811xnJznCaFIhKFnUaxlKQ=";
     };
     vendorHash = "sha256-sxmdef7HYrzwDRRkrazYatODKU1KM7Te1HXKN+IrHV0=";
     __structuredAttrs = true;
