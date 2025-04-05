From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] datamash: 1.8 -> 1.9
Date: Sat, 05 Apr 2025 12:41:02 +0000
Message-ID: <396321.patch.eb325dd24c2b@nixpkgs.nixlore.dev>
In-Reply-To: <396321@nixpkgs.nixlore.dev>
References: <396321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396321/commits/eb325dd24c2b90eb6507b60278f17bfc9b8d44ee
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/da/datamash/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/da/datamash/package.nix b/pkgs/by-name/da/datamash/package.nix
index abd51be89721..6a0acde45e2f 100644
--- a/pkgs/by-name/da/datamash/package.nix
+++ b/pkgs/by-name/da/datamash/package.nix
@@ -6,11 +6,11 @@
 
 stdenv.mkDerivation rec {
   pname = "datamash";
-  version = "1.8";
+  version = "1.9";
 
   src = fetchurl {
     url = "mirror://gnu/datamash/datamash-${version}.tar.gz";
-    sha256 = "sha256-etl+jH72Ft0DqlvWeuJMSIJy2z59H1d0FhwYt18p9v0=";
+    sha256 = "sha256-84Lr2gNlDdZ5Fh91j5wKbMkpMhNDjUp3qO2jJarLh9I=";
   };
 
   meta = with lib; {
