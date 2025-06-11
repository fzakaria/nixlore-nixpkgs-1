From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] seabios: 1.16.3 -> 1.17.0
Date: Wed, 11 Jun 2025 01:14:50 +0000
Message-ID: <415732.patch.bbdf440b8829@nixpkgs.nixlore.dev>
In-Reply-To: <415732@nixpkgs.nixlore.dev>
References: <415732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415732/commits/bbdf440b8829d6c14937102fc93116e8747a9324
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/seabios/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/se/seabios/package.nix b/pkgs/by-name/se/seabios/package.nix
index 99d900676185..a03cb8b0730c 100644
--- a/pkgs/by-name/se/seabios/package.nix
+++ b/pkgs/by-name/se/seabios/package.nix
@@ -34,12 +34,12 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "seabios";
-  version = "1.16.3";
+  version = "1.17.0";
 
   src = fetchgit {
     url = "https://git.seabios.org/seabios.git";
     rev = "rel-${finalAttrs.version}";
-    hash = "sha256-hWemj83cxdY8p+Jhkh5GcPvI0Sy5aKYZJCsKDjHTUUk=";
+    hash = "sha256-eDQpl8Mf30p9WRvsNW192ISfBnEtMCdsWjUbWMXWmWw=";
   };
 
   postPatch = ''
