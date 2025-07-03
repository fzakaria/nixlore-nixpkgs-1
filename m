From: "poz" <poz@poz.pet>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] julia-modules: remove unused arguments
Date: Thu, 03 Jul 2025 11:14:39 +0000
Message-ID: <422053.patch.efdf4611868a@nixpkgs.nixlore.dev>
In-Reply-To: <422053@nixpkgs.nixlore.dev>
References: <422053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422053/commits/efdf4611868a90248183e1f7559f5aa0c82fbf35
X-GitHub-Login: imnotpoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/julia-modules/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/julia-modules/default.nix b/pkgs/development/julia-modules/default.nix
index 01cabdb1eb42..8568c70e4c52 100644
--- a/pkgs/development/julia-modules/default.nix
+++ b/pkgs/development/julia-modules/default.nix
@@ -7,8 +7,6 @@
   makeWrapper,
   python3,
   runCommand,
-  system,
-  writeText,
   writeTextFile,
 
   # Artifacts dependencies
