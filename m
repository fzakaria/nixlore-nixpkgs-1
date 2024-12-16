From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vdr: 2.6.9 -> 2.7.3
Date: Mon, 16 Dec 2024 22:26:22 +0000
Message-ID: <365714.patch.c4bc609cdf81@nixpkgs.nixlore.dev>
In-Reply-To: <365714@nixpkgs.nixlore.dev>
References: <365714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365714/commits/c4bc609cdf81c0bf1115cc20cb15943cdfe5ad95
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/vdr/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/video/vdr/default.nix b/pkgs/applications/video/vdr/default.nix
index 0b80ad8186b2..17cfefbaee5b 100644
--- a/pkgs/applications/video/vdr/default.nix
+++ b/pkgs/applications/video/vdr/default.nix
@@ -17,12 +17,12 @@
 stdenv.mkDerivation rec {
 
   pname = "vdr";
-  version = "2.6.9";
+  version = "2.7.3";
 
   src = fetchgit {
     url = "git://git.tvdr.de/vdr.git";
     rev = version;
-    hash = "sha256-0Metur3+fQhomf+ClY9zXijNsr5wWkaqnzjUNXjsjss=";
+    hash = "sha256-S4kGnIqPEt12n+jnWhStJKajEq1FCQjgzOFNGD9JXbU=";
   };
 
   enableParallelBuilding = true;
