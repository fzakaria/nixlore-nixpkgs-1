From: "Erwin Boskma" <erwin@datarift.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] libgourou: 0.8.2 -> 0.8.7
Date: Tue, 27 May 2025 14:37:45 +0000
Message-ID: <411429.patch.64aa7ba7f072@nixpkgs.nixlore.dev>
In-Reply-To: <411429@nixpkgs.nixlore.dev>
References: <411429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411429/commits/64aa7ba7f0721c42d67aa55e2066e8d1d808772d
X-GitHub-Login: eboskma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libgourou/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libgourou/package.nix b/pkgs/by-name/li/libgourou/package.nix
index 7956656e104c..f55f52edd4b4 100644
--- a/pkgs/by-name/li/libgourou/package.nix
+++ b/pkgs/by-name/li/libgourou/package.nix
@@ -12,11 +12,11 @@
 
 stdenv.mkDerivation rec {
   pname = "libgourou";
-  version = "0.8.2";
+  version = "0.8.7";
 
   src = fetchzip {
-    sha256 = "sha256-adkrvBCgN07Ir+J3JFCy+X9p9609lj1w8nElrlHXTxc";
     url = "https://forge.soutade.fr/soutade/libgourou/archive/v${version}.tar.gz";
+    hash = "sha256-Tkft/pe3lH07pmyVibTEutIIvconUWDH1ZVN3qV4sSY=";
   };
 
   postPatch = ''
