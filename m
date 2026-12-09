From: "Heitor Augusto" <44377258+HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 30/35] cosmic-viewer: 1.11.0 -> 1.12.0
Date: Wed, 09 Dec 2026 11:20:51 +0000
Message-ID: <599787.patch.8ece6047dfc2@nixpkgs.nixlore.dev>
In-Reply-To: <599787@nixpkgs.nixlore.dev>
References: <599787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599787/commits/8ece6047dfc23445e390df80008d7d65d177ea82
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261209112051.1tYNDTOubujqHsWlORYJydmmRS0nQ5WonG6H4lLU1YE@z>

Diff: https://github.com/pop-os/cosmic-viewer/compare/epoch-1.11.0...epoch-1.12.0
(cherry picked from commit 5de45a1928a301e6c0fdc411fc56bd92857a3d32)
---
 pkgs/by-name/co/cosmic-viewer/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/co/cosmic-viewer/package.nix b/pkgs/by-name/co/cosmic-viewer/package.nix
index 8916902ca368..2d70352c6eec 100644
--- a/pkgs/by-name/co/cosmic-viewer/package.nix
+++ b/pkgs/by-name/co/cosmic-viewer/package.nix
@@ -10,17 +10,17 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "cosmic-viewer";
-  version = "1.11.0";
+  version = "1.12.0";
 
   # nixpkgs-update: no auto update
   src = fetchFromGitHub {
     owner = "pop-os";
     repo = "cosmic-viewer";
     tag = "epoch-${finalAttrs.version}";
-    hash = "sha256-HR/GQT8RbLBdT/jY1XgaUPaVeUJYx8SfhjuwLV+CSOo=";
+    hash = "sha256-AZ1ZJcwDFoU/FiXJKP0rjBLO76xdtUBo1W7i1TwsH68=";
   };
 
-  cargoHash = "sha256-fUtTCA5a3kn3O8O2aUoUA+23Yz3ynSIiDqxWPnDLi7o=";
+  cargoHash = "sha256-h7cPpTZAgvKslsvuuVFTxZflKiNMqrZjhAVGI/VGebk=";
 
   separateDebugInfo = true;
   __structuredAttrs = true;
