From: "Pavel Sobolev" <contact@paveloom.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pvs-studio: disable automatic updates
Date: Thu, 19 Dec 2024 18:49:14 +0000
Message-ID: <366610.patch.5ade7d902240@nixpkgs.nixlore.dev>
In-Reply-To: <366610@nixpkgs.nixlore.dev>
References: <366610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366610/commits/5ade7d90224094fd0bc1457ffc6cdfd703c40f57
X-GitHub-Login: paveloom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pv/pvs-studio/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/pv/pvs-studio/package.nix b/pkgs/by-name/pv/pvs-studio/package.nix
index 0d5144056f87..d6157bab9918 100644
--- a/pkgs/by-name/pv/pvs-studio/package.nix
+++ b/pkgs/by-name/pv/pvs-studio/package.nix
@@ -11,6 +11,7 @@
   pvs-studio,
 }:
 
+# nixpkgs-update: no auto update
 stdenv.mkDerivation rec {
   pname = "pvs-studio";
   version = "7.33.85330.89";
