From: "oTheAnalyst" <michaelvcumbo21@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] update shade ps4 to v 0.6.0
Date: Mon, 10 Mar 2025 17:32:13 +0000
Message-ID: <388760.patch.6c1a4a687a51@nixpkgs.nixlore.dev>
In-Reply-To: <388760@nixpkgs.nixlore.dev>
References: <388760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388760/commits/6c1a4a687a513aa6e1a4774720557ca9375d2bea
X-GitHub-Login: oTheAnalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sh/shadps4/package.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sh/shadps4/package.nix b/pkgs/by-name/sh/shadps4/package.nix
index 8ac3c120ee5b..7521fb851953 100644
--- a/pkgs/by-name/sh/shadps4/package.nix
+++ b/pkgs/by-name/sh/shadps4/package.nix
@@ -34,15 +34,14 @@
   zlib-ng,
   unstableGitUpdater,
 }:
-
 stdenv.mkDerivation (finalAttrs: {
   pname = "shadps4";
-  version = "0.5.0-unstable-2025-01-20";
+  version = "0.6.0-unstable-2025-01-31";
 
   src = fetchFromGitHub {
     owner = "shadps4-emu";
     repo = "shadPS4";
-    rev = "95a30b2b3e1aa4e20c3db632955cc67bbded0fb1";
+    rev = "ba1eb298dec48f88431068390232e3978ae07bda";
     hash = "sha256-52BhGKSUv+9asACNkppxiNm3Gja7r3LcXOIwhQR5ALs=";
     fetchSubmodules = true;
   };
