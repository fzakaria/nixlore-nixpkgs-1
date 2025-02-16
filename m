From: "Seth Flynn" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] protonplus: 0.4.20 -> 0.4.23
Date: Sun, 16 Feb 2025 20:37:47 +0000
Message-ID: <382656.patch.d13e1da0d4e6@nixpkgs.nixlore.dev>
In-Reply-To: <382656@nixpkgs.nixlore.dev>
References: <382656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382656/commits/d13e1da0d4e694b245908fc00f7a6a05e0c5161a
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Vysp3r/protonplus/compare/v0.4.20...v0.4.23

Changelog: https://github.com/Vysp3r/ProtonPlus/releases/tag/v0.4.23
(cherry picked from commit 8d6a40b72b6169efd8768c3a84ef9f8f1d53e4b5)
---
 pkgs/by-name/pr/protonplus/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pr/protonplus/package.nix b/pkgs/by-name/pr/protonplus/package.nix
index a6f442e055b0..9e38380dbb2a 100644
--- a/pkgs/by-name/pr/protonplus/package.nix
+++ b/pkgs/by-name/pr/protonplus/package.nix
@@ -20,13 +20,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "protonplus";
-  version = "0.4.20";
+  version = "0.4.23";
 
   src = fetchFromGitHub {
     owner = "Vysp3r";
     repo = "protonplus";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-nnobk1N+r1tLekc8CLiAULsEQFjgzoQQvRz3F8vVjzU=";
+    hash = "sha256-axVtURzMLPv+CgDJZj/TM4sfysW+GJWZ+MEe9Z6DhHE=";
   };
 
   nativeBuildInputs = [
