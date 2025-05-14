From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] netdiscover: 0.11 -> 0.20
Date: Wed, 14 May 2025 13:32:04 +0000
Message-ID: <407020.patch.ee67a99ff3de@nixpkgs.nixlore.dev>
In-Reply-To: <407020@nixpkgs.nixlore.dev>
References: <407020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407020/commits/ee67a99ff3deca6959e38b6a2a3762cd047f5ecd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/netdiscover/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ne/netdiscover/package.nix b/pkgs/by-name/ne/netdiscover/package.nix
index 9886a73fe65c..cd508518ee1d 100644
--- a/pkgs/by-name/ne/netdiscover/package.nix
+++ b/pkgs/by-name/ne/netdiscover/package.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation rec {
   pname = "netdiscover";
-  version = "0.11";
+  version = "0.20";
 
   src = fetchFromGitHub {
     owner = "netdiscover-scanner";
     repo = pname;
     tag = version;
-    hash = "sha256-LUM6vl6pohrTW3X9c1FaDE7j9mvMuAiDkFBKWc4KZso=";
+    hash = "sha256-I3t9GsgKFo/eJrqYzj8T2Epfi3SURicwRYPBK25uHEw=";
   };
 
   nativeBuildInputs = [ autoreconfHook ];
