From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] top-git: 0.19.13 -> 0.19.14
Date: Fri, 07 Feb 2025 15:59:22 +0000
Message-ID: <380122.patch.8cd960c4db0f@nixpkgs.nixlore.dev>
In-Reply-To: <380122@nixpkgs.nixlore.dev>
References: <380122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380122/commits/8cd960c4db0fb61b8a25d2f60d89afe3b10716c4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/to/top-git/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/to/top-git/package.nix b/pkgs/by-name/to/top-git/package.nix
index 77f034c748c3..77d981b36c87 100644
--- a/pkgs/by-name/to/top-git/package.nix
+++ b/pkgs/by-name/to/top-git/package.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation rec {
   pname = "topgit";
-  version = "0.19.13";
+  version = "0.19.14";
 
   src = fetchFromGitHub {
     owner = "mackyle";
     repo = "topgit";
     rev = "${pname}-${version}";
-    sha256 = "sha256-K0X1DGc1LQsoteUhoHLxVJRrZaaPLKSSF61OKyGB5Qg=";
+    sha256 = "sha256-FMrkoJwgBkFvi3tewtqu+b9sRuNPCNCG6BrcnAbx0sk=";
   };
 
   makeFlags = [ "prefix=${placeholder "out"}" ];
