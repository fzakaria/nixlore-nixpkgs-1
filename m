From: "Paul Meyer" <katexochen0@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] go: introduce go_latest/buildGoModuleLatest
Date: Sat, 22 Feb 2025 12:46:05 +0000
Message-ID: <384229.patch.da927dda898f@nixpkgs.nixlore.dev>
In-Reply-To: <384229@nixpkgs.nixlore.dev>
References: <384229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384229/commits/da927dda898f642a56ab93f61e60de4a3772a6ce
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Paul Meyer <katexochen0@gmail.com>
---
 pkgs/top-level/all-packages.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 34f7ba025499..0444b25c212e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11665,6 +11665,9 @@ with pkgs;
   go = go_1_24;
   buildGoModule = buildGo124Module;
 
+  go_latest = go_1_24;
+  buildGoLatestModule = buildGo124Module;
+
   go_1_23 = callPackage ../development/compilers/go/1.23.nix { };
   buildGo123Module = callPackage ../build-support/go/module.nix {
     go = buildPackages.go_1_23;
