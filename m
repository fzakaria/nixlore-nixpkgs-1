From: "Saeverix" <email@github.vries.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ptyxis: 47.5 -> 47.6
Date: Wed, 15 Jan 2025 10:52:21 +0000
Message-ID: <374015.patch.abaf15913f3d@nixpkgs.nixlore.dev>
In-Reply-To: <374015@nixpkgs.nixlore.dev>
References: <374015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374015/commits/abaf15913f3db92197afee03b8119432072c1fd2
X-GitHub-Login: Saeverix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://gitlab.gnome.org/chergert/ptyxis/-/compare/47.5...47.6
---
 pkgs/by-name/pt/ptyxis/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pt/ptyxis/package.nix b/pkgs/by-name/pt/ptyxis/package.nix
index 56676c62505d..41ef7d512198 100644
--- a/pkgs/by-name/pt/ptyxis/package.nix
+++ b/pkgs/by-name/pt/ptyxis/package.nix
@@ -16,14 +16,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "ptyxis";
-  version = "47.5";
+  version = "47.6";
 
   src = fetchFromGitLab {
     domain = "gitlab.gnome.org";
     owner = "chergert";
     repo = "ptyxis";
     rev = finalAttrs.version;
-    hash = "sha256-h5e+H4Tf7T1poM1Srf/ZINk5chScXNFLaEqtlMgrhHs=";
+    hash = "sha256-q8JDQfTRKNnfSXtM26ezgjo6OHReOYrjf2aCMBTgbyc=";
   };
 
   nativeBuildInputs = [
