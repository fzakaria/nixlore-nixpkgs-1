From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sladeUnstable: unstable-2023-09-30 -> unstable-2024-02-09
Date: Thu, 04 Jan 2024 23:51:50 +0000
Message-ID: <278799.patch.0c00f5eac6bf@nixpkgs.nixlore.dev>
In-Reply-To: <278799@nixpkgs.nixlore.dev>
References: <278799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278799/commits/0c00f5eac6bf537308c6d203b546dcea9e6904d6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/doom-ports/slade/git.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/games/doom-ports/slade/git.nix b/pkgs/games/doom-ports/slade/git.nix
index 7ecc5d5d1b6a..3542fcad0d84 100644
--- a/pkgs/games/doom-ports/slade/git.nix
+++ b/pkgs/games/doom-ports/slade/git.nix
@@ -20,13 +20,13 @@
 
 stdenv.mkDerivation rec {
   pname = "slade";
-  version = "unstable-2023-09-30";
+  version = "unstable-2024-02-09";
 
   src = fetchFromGitHub {
     owner = "sirjuddington";
     repo = "SLADE";
-    rev = "d05af4bd3a9a655dfe17d02760bab3542cc0b909";
-    sha256 = "sha256-lzTSE0WH+4fOad9E/pL3LDc4L151W0hFEmD0zsS0gpQ=";
+    rev = "1af7d45e8d8770189b8066a99f704740a0f1278b";
+    sha256 = "sha256-l6/ik/c84XLFl/PyskSA/fxESPQlG6FLeVvrNtP0spQ=";
   };
 
   postPatch = lib.optionalString (!stdenv.hostPlatform.isx86) ''
