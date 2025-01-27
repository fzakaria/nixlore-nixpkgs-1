From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] shadps4: 0.5.0-unstable-2025-01-20 -> 0.5.0-unstable-2025-01-26
Date: Mon, 27 Jan 2025 07:43:02 +0000
Message-ID: <377232.patch.7562665ee6da@nixpkgs.nixlore.dev>
In-Reply-To: <377232@nixpkgs.nixlore.dev>
References: <377232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377232/commits/7562665ee6da1c08d1488d96463cc58f85469492
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sh/shadps4/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sh/shadps4/package.nix b/pkgs/by-name/sh/shadps4/package.nix
index 8ac3c120ee5b..5a13785d3deb 100644
--- a/pkgs/by-name/sh/shadps4/package.nix
+++ b/pkgs/by-name/sh/shadps4/package.nix
@@ -37,13 +37,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "shadps4";
-  version = "0.5.0-unstable-2025-01-20";
+  version = "0.5.0-unstable-2025-01-26";
 
   src = fetchFromGitHub {
     owner = "shadps4-emu";
     repo = "shadPS4";
-    rev = "95a30b2b3e1aa4e20c3db632955cc67bbded0fb1";
-    hash = "sha256-52BhGKSUv+9asACNkppxiNm3Gja7r3LcXOIwhQR5ALs=";
+    rev = "6f04ea18e4f3d87e9a89f0fefcc1c8c722a87de6";
+    hash = "sha256-3sRMfQcFvUVWsw57gpaw2oiMX4PNuubUAXJ9n650qLQ=";
     fetchSubmodules = true;
   };
 
