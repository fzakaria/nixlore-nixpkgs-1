From: "Tiago Ferreira" <me@tiferrei.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] skimpdf 1.7.3 -> 1.7.9
Date: Wed, 07 May 2025 15:43:53 +0000
Message-ID: <404955.patch.e25c95d5bd8c@nixpkgs.nixlore.dev>
In-Reply-To: <404955@nixpkgs.nixlore.dev>
References: <404955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404955/commits/e25c95d5bd8ce8b739251ccbdab186d2fb12e54c
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f2bd93006bd013d00d1c8f429aaa9bf399d2e352)
---
 pkgs/by-name/sk/skimpdf/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sk/skimpdf/package.nix b/pkgs/by-name/sk/skimpdf/package.nix
index 07167de4d48b..84c79a8c547b 100644
--- a/pkgs/by-name/sk/skimpdf/package.nix
+++ b/pkgs/by-name/sk/skimpdf/package.nix
@@ -6,12 +6,12 @@
 }:
 stdenv.mkDerivation rec {
   pname = "Skim";
-  version = "1.7.3";
+  version = "1.7.9";
 
   src = fetchurl {
     name = "Skim-${version}.dmg";
     url = "mirror://sourceforge/project/skim-app/Skim/Skim-${version}/Skim-${version}.dmg";
-    hash = "sha256-AMHEzlipL0Bv68Gnyq040t4DQhPkQcmDixZ6Oo0Vobc=";
+    hash = "sha256-0IfdLeH6RPxf4OZWnNltN7tvvZWbWDQaMCmazd4UUi4=";
   };
 
   nativeBuildInputs = [ undmg ];
