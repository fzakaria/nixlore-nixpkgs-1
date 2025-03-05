From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sioyek: 2.0.0-unstable-2025-02-20 -> sioyek3-alpha0-unstable-2025-03-05
Date: Wed, 05 Mar 2025 18:54:33 +0000
Message-ID: <387360.patch.2450c26f2324@nixpkgs.nixlore.dev>
In-Reply-To: <387360@nixpkgs.nixlore.dev>
References: <387360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387360/commits/2450c26f232430cde4da255c592b92486378ddfb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/sioyek/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/si/sioyek/package.nix b/pkgs/by-name/si/sioyek/package.nix
index fc12436e786f..081612f93e21 100644
--- a/pkgs/by-name/si/sioyek/package.nix
+++ b/pkgs/by-name/si/sioyek/package.nix
@@ -15,13 +15,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "sioyek";
-  version = "2.0.0-unstable-2025-02-20";
+  version = "sioyek3-alpha0-unstable-2025-03-05";
 
   src = fetchFromGitHub {
     owner = "ahrm";
     repo = "sioyek";
-    rev = "a64ad82b2c14e1ef821c13ddf1291ebb6aaafca6";
-    hash = "sha256-aI8GqXAgyh5VkayEQbaXOK+JQKzqVqQs8RO3CdOsgX8=";
+    rev = "990c77ede322417a6f70678c2e20391023b67176";
+    hash = "sha256-bIaLcfO6x/tDTxD1RdtinBHMv3MHCulbghCCKugVrVA=";
   };
 
   buildInputs =
