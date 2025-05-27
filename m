From: "Erwin Boskma" <erwin@datarift.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] libgourou: Update src URL
Date: Tue, 27 May 2025 14:37:44 +0000
Message-ID: <411429.patch.6325ef64df20@nixpkgs.nixlore.dev>
In-Reply-To: <411429@nixpkgs.nixlore.dev>
References: <411429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411429/commits/6325ef64df2065516dc7f1479298214c2fa3bae3
X-GitHub-Login: eboskma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libgourou/package.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libgourou/package.nix b/pkgs/by-name/li/libgourou/package.nix
index cc669b512030..7956656e104c 100644
--- a/pkgs/by-name/li/libgourou/package.nix
+++ b/pkgs/by-name/li/libgourou/package.nix
@@ -15,9 +15,8 @@ stdenv.mkDerivation rec {
   version = "0.8.2";
 
   src = fetchzip {
-    url = "https://indefero.soutade.fr/p/libgourou/source/download/v${version}/";
     sha256 = "sha256-adkrvBCgN07Ir+J3JFCy+X9p9609lj1w8nElrlHXTxc";
-    extension = "zip";
+    url = "https://forge.soutade.fr/soutade/libgourou/archive/v${version}.tar.gz";
   };
 
   postPatch = ''
