From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] liblscp: 1.0.0 -> 1.0.1
Date: Fri, 28 Mar 2025 13:02:51 +0000
Message-ID: <393998.patch.d75f7b2959f8@nixpkgs.nixlore.dev>
In-Reply-To: <393998@nixpkgs.nixlore.dev>
References: <393998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393998/commits/d75f7b2959f8c6ca463e9e630ecee12e823adab5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/liblscp/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/liblscp/package.nix b/pkgs/by-name/li/liblscp/package.nix
index 97c48cfa2ca2..daea8f6fc48a 100644
--- a/pkgs/by-name/li/liblscp/package.nix
+++ b/pkgs/by-name/li/liblscp/package.nix
@@ -8,11 +8,11 @@
 
 stdenv.mkDerivation rec {
   pname = "liblscp";
-  version = "1.0.0";
+  version = "1.0.1";
 
   src = fetchurl {
     url = "https://download.linuxsampler.org/packages/${pname}-${version}.tar.gz";
-    sha256 = "sha256-ZaPfB3Veg1YCBHieoK9fFqL0tB4PiNsY81oJmn2rd/I=";
+    sha256 = "sha256-21SjPA5emMRKEQIukhg7r3uXfnByEpNkGhCepNu09sc=";
   };
 
   postPatch = ''
