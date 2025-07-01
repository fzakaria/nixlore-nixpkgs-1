From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sladeUnstable: 3.2.7-unstable-2025-06-20 -> 3.2.7-unstable-2025-06-29
Date: Tue, 01 Jul 2025 22:45:03 +0000
Message-ID: <421628.patch.33eb97246a3d@nixpkgs.nixlore.dev>
In-Reply-To: <421628@nixpkgs.nixlore.dev>
References: <421628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421628/commits/33eb97246a3d183bbf231c55e8c36b09e4b87ea0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/doom-ports/slade/git.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/games/doom-ports/slade/git.nix b/pkgs/games/doom-ports/slade/git.nix
index 50929eb5c08a..d15b314cbfc6 100644
--- a/pkgs/games/doom-ports/slade/git.nix
+++ b/pkgs/games/doom-ports/slade/git.nix
@@ -22,13 +22,13 @@
 
 stdenv.mkDerivation {
   pname = "slade";
-  version = "3.2.7-unstable-2025-06-20";
+  version = "3.2.7-unstable-2025-06-29";
 
   src = fetchFromGitHub {
     owner = "sirjuddington";
     repo = "SLADE";
-    rev = "1c8bb341ef0ec8393de0ce1f951a033daf334cf0";
-    hash = "sha256-FMBSgavYdk+0TZt4/GttAauSjcGLaFiI51sGUw1X8/0=";
+    rev = "c89e00707c79f7a1616a57414c5957dc773810e3";
+    hash = "sha256-XjF2jgO28nU/DvuNLAubkUgVXvl8m6vQlKv6Byqfp6o=";
   };
 
   nativeBuildInputs = [
