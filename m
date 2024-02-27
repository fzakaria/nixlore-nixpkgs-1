From: "NixOS" <you@example.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] tart: 2.7.1 -> 2.7.2
Date: Tue, 27 Feb 2024 21:01:29 +0000
Message-ID: <291920.patch.b0615db7fe02@nixpkgs.nixlore.dev>
In-Reply-To: <291920@nixpkgs.nixlore.dev>
References: <291920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291920/commits/b0615db7fe02db8bff853310b5106f12fccf0887
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/virtualization/tart/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/virtualization/tart/default.nix b/pkgs/applications/virtualization/tart/default.nix
index f5f8d5058276..e8791404fb87 100644
--- a/pkgs/applications/virtualization/tart/default.nix
+++ b/pkgs/applications/virtualization/tart/default.nix
@@ -10,11 +10,11 @@
 }:
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "tart";
-  version = "2.7.1";
+  version = "2.7.2";
 
   src = fetchurl {
       url = "https://github.com/cirruslabs/tart/releases/download/${finalAttrs.version}/tart-arm64.tar.gz";
-      hash = "sha256-MwcMKTR4MgYsteZnqCumXapFGj2eBxYxl8DKT5pDGtk=";
+      hash = "sha256-Z/LZ8g1/FYT7Jh943tFxN8L5HeNf0CVz1VEJj+2fCd8=";
   };
   sourceRoot = ".";
 
