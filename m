From: "Rouven Czerwinski" <rouven@czerwinskis.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xwayland: 24.1.4 -> 24.1.5
Date: Wed, 05 Feb 2025 19:05:44 +0000
Message-ID: <379675.patch.79e943327f3c@nixpkgs.nixlore.dev>
In-Reply-To: <379675@nixpkgs.nixlore.dev>
References: <379675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379675/commits/79e943327f3cb0daf373df2244e505351d3bf71a
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 5458411446e35a3e4dcef2c88a75156a431e66f3)
---
 pkgs/servers/x11/xorg/xwayland.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/x11/xorg/xwayland.nix b/pkgs/servers/x11/xorg/xwayland.nix
index eb46bb349a43..ff7e99bcb0bf 100644
--- a/pkgs/servers/x11/xorg/xwayland.nix
+++ b/pkgs/servers/x11/xorg/xwayland.nix
@@ -51,11 +51,11 @@
 
 stdenv.mkDerivation rec {
   pname = "xwayland";
-  version = "24.1.4";
+  version = "24.1.5";
 
   src = fetchurl {
     url = "mirror://xorg/individual/xserver/${pname}-${version}.tar.xz";
-    hash = "sha256-2Wp426uBn1V1AXNERESZW1Ax69zBW3ev672NvAKvNPQ=";
+    hash = "sha256-y0vRcOb6a1RboFZ76PaT0u7M/GLQTGcDfdFPBtqtNh0=";
   };
 
   postPatch = ''
