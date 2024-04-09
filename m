From: "Thomas Watson" <twatson52@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] quartus-prime-lite: add more qsys requirements
Date: Tue, 09 Apr 2024 20:57:39 +0000
Message-ID: <302931.patch.79c220344cf8@nixpkgs.nixlore.dev>
In-Reply-To: <302931@nixpkgs.nixlore.dev>
References: <302931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302931/commits/79c220344cf8096e636a976c12c9c459b0fd1b82
X-GitHub-Login: tpwrules
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Needed on certain systems and for certain SoC designs.
---
 pkgs/applications/editors/quartus-prime/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/editors/quartus-prime/default.nix b/pkgs/applications/editors/quartus-prime/default.nix
index 8275be235b43..679a9ffbd2a1 100644
--- a/pkgs/applications/editors/quartus-prime/default.nix
+++ b/pkgs/applications/editors/quartus-prime/default.nix
@@ -37,6 +37,8 @@ in buildFHSEnv rec {
     # qsys requirements
     xorg.libXtst
     xorg.libXi
+    dejavu_fonts
+    gnumake
   ];
 
   # Also support 32-bit executables.
