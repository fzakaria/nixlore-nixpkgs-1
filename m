From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] shadps4: 0.5.0-unstable-2025-01-02 -> 0.5.0-unstable-2025-01-20
Date: Tue, 21 Jan 2025 15:21:06 +0000
Message-ID: <375561.patch.7e8ac6bf0ea2@nixpkgs.nixlore.dev>
In-Reply-To: <375561@nixpkgs.nixlore.dev>
References: <375561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375561/commits/7e8ac6bf0ea227db1afa8a168f85e5f622501d04
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Required for Boost 1.87.
---
 pkgs/by-name/sh/shadps4/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sh/shadps4/package.nix b/pkgs/by-name/sh/shadps4/package.nix
index 6c5fc826bcfc..bfbd2c60744b 100644
--- a/pkgs/by-name/sh/shadps4/package.nix
+++ b/pkgs/by-name/sh/shadps4/package.nix
@@ -37,13 +37,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "shadps4";
-  version = "0.5.0-unstable-2025-01-02";
+  version = "0.5.0-unstable-2025-01-20";
 
   src = fetchFromGitHub {
     owner = "shadps4-emu";
     repo = "shadPS4";
-    rev = "596f4cdf0e66a97c9d2d4272091d8c0167a5b8e1";
-    hash = "sha256-apwAl8TCzSKchqYGHV0UsMSGErF4GgiwhlwmOPWpeLs=";
+    rev = "95a30b2b3e1aa4e20c3db632955cc67bbded0fb1";
+    hash = "sha256-52BhGKSUv+9asACNkppxiNm3Gja7r3LcXOIwhQR5ALs=";
     fetchSubmodules = true;
   };
 
