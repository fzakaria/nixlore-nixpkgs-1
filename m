From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clips: 6.4.1 -> 6.4.2
Date: Mon, 24 Feb 2025 12:50:18 +0000
Message-ID: <384756.patch.1048073c0040@nixpkgs.nixlore.dev>
In-Reply-To: <384756@nixpkgs.nixlore.dev>
References: <384756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384756/commits/1048073c00409584a1f008ee8da320d0295b0b18
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/clips/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cl/clips/package.nix b/pkgs/by-name/cl/clips/package.nix
index df9916098d33..705e9e18ebff 100644
--- a/pkgs/by-name/cl/clips/package.nix
+++ b/pkgs/by-name/cl/clips/package.nix
@@ -5,14 +5,14 @@
 }:
 
 stdenv.mkDerivation rec {
-  version = "6.4.1";
+  version = "6.4.2";
   pname = "clips";
 
   src = fetchurl {
     url = "mirror://sourceforge/clipsrules/CLIPS/${version}/clips_core_source_${
       builtins.replaceStrings [ "." ] [ "" ] version
     }.tar.gz";
-    hash = "sha256-qk87uLFZZL9HNPNlyVh+Mplr3dP1C/z1O5UVS+rnbuM=";
+    hash = "sha256-YIoesvxunK/zDWPWhAlfC8pxCPIpTSHub1YXQnwQRVo=";
   };
 
   postPatch = ''
