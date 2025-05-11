From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fzf-git-sh: 0-unstable-2025-02-20 -> 0-unstable-2025-05-08
Date: Sun, 11 May 2025 17:18:02 +0000
Message-ID: <406226.patch.c42e7360fbf1@nixpkgs.nixlore.dev>
In-Reply-To: <406226@nixpkgs.nixlore.dev>
References: <406226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406226/commits/c42e7360fbf109f398f5a6b3cb8b5dcb1965925a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fz/fzf-git-sh/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fz/fzf-git-sh/package.nix b/pkgs/by-name/fz/fzf-git-sh/package.nix
index 4206d0eb051f..ef77e5f3c9de 100644
--- a/pkgs/by-name/fz/fzf-git-sh/package.nix
+++ b/pkgs/by-name/fz/fzf-git-sh/package.nix
@@ -18,13 +18,13 @@
 
 stdenv.mkDerivation rec {
   pname = "fzf-git-sh";
-  version = "0-unstable-2025-02-20";
+  version = "0-unstable-2025-05-08";
 
   src = fetchFromGitHub {
     owner = "junegunn";
     repo = "fzf-git.sh";
-    rev = "6651e719da630cd8e6e00191af7f225f6d13a801";
-    hash = "sha256-FgJ5eyGU5EXmecwdjbiV+/rnyRaSMi8BLYWayeYgCJw=";
+    rev = "3ec3e97d1cc75ec97c0ab923ed5aa567aee01a5e";
+    hash = "sha256-hkxbFYCogrIhnAGs3lcqY8Zv51/TAfM6zB9G78UuYSA=";
   };
 
   dontBuild = true;
