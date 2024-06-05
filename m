From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] apl386: unstable-2022-03-07 -> 0-unstable-2024-01-10
Date: Wed, 05 Jun 2024 07:52:01 +0000
Message-ID: <317378.patch.624ea9d72f0a@nixpkgs.nixlore.dev>
In-Reply-To: <317378@nixpkgs.nixlore.dev>
References: <317378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317378/commits/624ea9d72f0aa499d1905d52b20659862373a433
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

version fix
---
 pkgs/data/fonts/apl386/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/data/fonts/apl386/default.nix b/pkgs/data/fonts/apl386/default.nix
index e1bab248f394..bfbb00dedeed 100644
--- a/pkgs/data/fonts/apl386/default.nix
+++ b/pkgs/data/fonts/apl386/default.nix
@@ -2,13 +2,13 @@
 
 stdenvNoCC.mkDerivation {
   pname = "apl386";
-  version = "unstable-2022-03-07";
+  version = "0-unstable-2024-01-10";
 
   src = fetchFromGitHub {
     owner = "abrudz";
     repo = "APL386";
-    rev = "6332c9dbb588946a0e8c9d7984dd0c003eeea266";
-    hash = "sha256-oHk4e7NRgAjGtZzQmZToYz7wCZETaj7/yRwZMeeYF2M=";
+    rev = "43ebc6349506b0e7ab5c49f6b08f8afe66c4d9c5";
+    hash = "sha256-MLHSYHFyI9eKdrE/yM7u4vu4Dz6riEk7XQTUuAXPfzM=";
   };
 
   installPhase = ''
