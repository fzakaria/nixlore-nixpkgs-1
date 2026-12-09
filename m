From: "Heitor Augusto" <44377258+HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/35] cosmic-edit: 1.11.0 -> 1.12.0
Date: Wed, 09 Dec 2026 11:20:26 +0000
Message-ID: <599787.patch.0515993c92f2@nixpkgs.nixlore.dev>
In-Reply-To: <599787@nixpkgs.nixlore.dev>
References: <599787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599787/commits/0515993c92f22b1ad8e5f5e1afe5f50d97757a31
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261209112026.2jG4T0cfPm8my-g0p1Tut7SD_gF0gUgEIuf2o44THEs@z>

Diff: https://github.com/pop-os/cosmic-edit/compare/epoch-1.11.0...epoch-1.12.0
(cherry picked from commit 31b1133c43befbeff13a2b4b4fe219f6d4ad484c)
---
 pkgs/by-name/co/cosmic-edit/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/co/cosmic-edit/package.nix b/pkgs/by-name/co/cosmic-edit/package.nix
index d3e47b2c915c..9d0916e0e1ca 100644
--- a/pkgs/by-name/co/cosmic-edit/package.nix
+++ b/pkgs/by-name/co/cosmic-edit/package.nix
@@ -18,21 +18,21 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "cosmic-edit";
-  version = "1.11.0";
+  version = "1.12.0";
 
   # nixpkgs-update: no auto update
   src = fetchFromGitHub {
     owner = "pop-os";
     repo = "cosmic-edit";
     tag = "epoch-${finalAttrs.version}";
-    hash = "sha256-zgmzf3xLnL85RJuCRV9ED+fl+t4taNGucTD4Mw+bIVs=";
+    hash = "sha256-z5nkHFcJZS0Kug4mbF7faxQtKKiqhR30Qher1TJW6vI=";
   };
 
   postPatch = ''
     substituteInPlace justfile --replace-fail '#!/usr/bin/env' "#!$(command -v env)"
   '';
 
-  cargoHash = "sha256-4f9CAYdr/O2xfOzn3Fu0tpTaay4m7+6683ZjaDn3Iiw=";
+  cargoHash = "sha256-RuGN4dQfEj+CR4duXiD/JOMBOu8vJlORq7Ub2juYH80=";
 
   separateDebugInfo = true;
   __structuredAttrs = true;
