From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sladeUnstable: 3.2.7-unstable-2025-05-09 -> 3.2.7-unstable-2025-05-31
Date: Mon, 02 Jun 2025 08:57:25 +0000
Message-ID: <413177.patch.6d26f0e865e5@nixpkgs.nixlore.dev>
In-Reply-To: <413177@nixpkgs.nixlore.dev>
References: <413177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413177/commits/6d26f0e865e57c0dcd61a3f71d705e22aef7d816
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/doom-ports/slade/git.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/games/doom-ports/slade/git.nix b/pkgs/games/doom-ports/slade/git.nix
index 941ec75df7b2..205e6ec50af2 100644
--- a/pkgs/games/doom-ports/slade/git.nix
+++ b/pkgs/games/doom-ports/slade/git.nix
@@ -22,13 +22,13 @@
 
 stdenv.mkDerivation {
   pname = "slade";
-  version = "3.2.7-unstable-2025-05-09";
+  version = "3.2.7-unstable-2025-05-31";
 
   src = fetchFromGitHub {
     owner = "sirjuddington";
     repo = "SLADE";
-    rev = "a515292e74f92f6a54f29feb96cc198aa1981f1b";
-    hash = "sha256-4H4L9PXhBmoDl1ZorlMPp7zSSX7G94VIcyjdX7zYauk=";
+    rev = "996bf5de51072d99846bf2a8a82c92d7fce58741";
+    hash = "sha256-TDPT+UbDrw3GDY9exX8QYBsNpyHG5n3Hw3vAxGJ9M3o=";
   };
 
   nativeBuildInputs = [
