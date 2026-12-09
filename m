From: "Heitor Augusto" <44377258+HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/35] cosmic-osk: 1.11.0 -> 1.12.0
Date: Wed, 09 Dec 2026 11:20:36 +0000
Message-ID: <599787.patch.c3afa612b11c@nixpkgs.nixlore.dev>
In-Reply-To: <599787@nixpkgs.nixlore.dev>
References: <599787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599787/commits/c3afa612b11c5b6511ed75c4267f0aee41475474
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261209112036.j2g03sbAAE8_AtAmhOLNJCW9svhW_XhiB14g_-AxZ5w@z>

Diff: https://github.com/pop-os/cosmic-osk/compare/epoch-1.11.0...epoch-1.12.0
(cherry picked from commit 5ddd9b692fd0da8135bc725854748631d9b99ed2)
---
 pkgs/by-name/co/cosmic-osk/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/co/cosmic-osk/package.nix b/pkgs/by-name/co/cosmic-osk/package.nix
index ce94f971bad0..c56d3fab9d98 100644
--- a/pkgs/by-name/co/cosmic-osk/package.nix
+++ b/pkgs/by-name/co/cosmic-osk/package.nix
@@ -12,17 +12,17 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "cosmic-osk";
-  version = "1.11.0";
+  version = "1.12.0";
 
   # nixpkgs-update: no auto update
   src = fetchFromGitHub {
     owner = "pop-os";
     repo = "cosmic-osk";
     tag = "epoch-${finalAttrs.version}";
-    hash = "sha256-rw8BMxgr5MzmCj8THSOr/TE2GsAMxgC2YXgONVppYzc=";
+    hash = "sha256-STAsPrBHaiAZjGr6tlSzFKH0zq5K0ATRJUQFPGl/NKU=";
   };
 
-  cargoHash = "sha256-3aAaceBp6fDQc0KDwY5L922tGvK+5z5Kbzyy+De6Hkg=";
+  cargoHash = "sha256-mYXUMhdo9owHqnpZZlY1Rlr4qZAsGd/jILzp7hHpEUU=";
 
   separateDebugInfo = true;
   __structuredAttrs = true;
