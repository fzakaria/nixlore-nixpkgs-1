From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nvrh: 0.1.13 -> 0.1.14
Date: Mon, 21 Oct 2024 21:52:38 +0000
Message-ID: <350355.patch.43b720e23e9c@nixpkgs.nixlore.dev>
In-Reply-To: <350355@nixpkgs.nixlore.dev>
References: <350355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350355/commits/43b720e23e9cf1e5a510bcad3c54db03cf270550
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/mikew/nvrh/compare/refs/tags/v0.1.13...v0.1.14

Changelog: https://github.com/mikew/nvrh/blob/refs/tags/v0.1.14/CHANGELOG.md
---
 pkgs/by-name/nv/nvrh/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/nv/nvrh/package.nix b/pkgs/by-name/nv/nvrh/package.nix
index 8faaeec11a0f..eb574a043940 100644
--- a/pkgs/by-name/nv/nvrh/package.nix
+++ b/pkgs/by-name/nv/nvrh/package.nix
@@ -8,13 +8,13 @@
 
 buildGoModule rec {
   pname = "nvrh";
-  version = "0.1.13";
+  version = "0.1.14";
 
   src = fetchFromGitHub {
     owner = "mikew";
     repo = "nvrh";
     rev = "refs/tags/v${version}";
-    hash = "sha256-fVoyxq2iCUANEsq+mCaQnBV9kQ59PZsGi9r7bSwStwQ=";
+    hash = "sha256-ff+ZdUScgAaNHASYAASQ/lfkCyX600kNw2Rjpr3TbBc=";
   };
 
   postPatch = ''
