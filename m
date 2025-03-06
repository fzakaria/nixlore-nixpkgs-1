From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] miniupnpc: 2.3.1 -> 2.3.2
Date: Thu, 06 Mar 2025 06:55:36 +0000
Message-ID: <387514.patch.6936a7042c53@nixpkgs.nixlore.dev>
In-Reply-To: <387514@nixpkgs.nixlore.dev>
References: <387514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387514/commits/6936a7042c53fcb124eea325d6c6c95a5065edb8
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes: https://github.com/miniupnp/miniupnp/blob/miniupnpc_2_3_2/miniupnpc/Changelog.txt
---
 pkgs/by-name/mi/miniupnpc/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mi/miniupnpc/package.nix b/pkgs/by-name/mi/miniupnpc/package.nix
index f9d98003fb10..b8b2fc0234e3 100644
--- a/pkgs/by-name/mi/miniupnpc/package.nix
+++ b/pkgs/by-name/mi/miniupnpc/package.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation rec {
   pname = "miniupnpc";
-  version = "2.3.1";
+  version = "2.3.2";
 
   src = fetchFromGitHub {
     owner = "miniupnp";
     repo = "miniupnp";
     rev = "miniupnpc_${lib.replaceStrings [ "." ] [ "_" ] version}";
-    hash = "sha256-kGbw1/2mskFTbPuDTEoGYtOl+H+XyLESF7zaZPD81k8=";
+    hash = "sha256-Fjd4JPk6Uc7cPPQu9NiBv82XArd11TW+7sTL3wC9/+s=";
   };
 
   sourceRoot = "${src.name}/miniupnpc";
