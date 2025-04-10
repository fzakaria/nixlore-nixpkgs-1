From: "Seth Flynn" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] boatswain: 0.4.0 -> 5.0
Date: Thu, 10 Apr 2025 17:29:32 +0000
Message-ID: <397752.patch.dc2a7286caa7@nixpkgs.nixlore.dev>
In-Reply-To: <397752@nixpkgs.nixlore.dev>
References: <397752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397752/commits/dc2a7286caa7a696b562743fc429c302a7d70b0b
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://gitlab.gnome.org/World/boatswain/-/compare/0.4.0..5.0

Changelog: https://gitlab.gnome.org/World/boatswain/-/releases/5.0
(cherry picked from commit 38c67b988a18f095d3a283ed7a9f921c77c9daae)
---
 pkgs/by-name/bo/boatswain/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/bo/boatswain/package.nix b/pkgs/by-name/bo/boatswain/package.nix
index c5ee5f941cfa..cb49a6e3c42e 100644
--- a/pkgs/by-name/bo/boatswain/package.nix
+++ b/pkgs/by-name/bo/boatswain/package.nix
@@ -23,14 +23,14 @@
 
 stdenv.mkDerivation rec {
   pname = "boatswain";
-  version = "0.4.0";
+  version = "5.0";
 
   src = fetchFromGitLab {
     domain = "gitlab.gnome.org";
     owner = "World";
     repo = "boatswain";
-    rev = version;
-    hash = "sha256-Yqf7NJMyE6mg1zJJCLrIr6Emwt/nvlLHLAEtCXqFT8M=";
+    tag = version;
+    hash = "sha256-XE4MxaV9BXl5EQjumO/6HhRHfAyjjc5BeYFPAa+mdWY=";
   };
 
   nativeBuildInputs = [
