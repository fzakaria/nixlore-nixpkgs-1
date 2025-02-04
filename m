From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] alacritty-theme: 0-unstable-2025-01-21 -> 0-unstable-2025-01-27
Date: Tue, 04 Feb 2025 12:37:02 +0000
Message-ID: <379333.patch.3c0a25d30a3e@nixpkgs.nixlore.dev>
In-Reply-To: <379333@nixpkgs.nixlore.dev>
References: <379333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379333/commits/3c0a25d30a3e26ccf0df13cbde09539d1d3ee08a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/al/alacritty-theme/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/al/alacritty-theme/package.nix b/pkgs/by-name/al/alacritty-theme/package.nix
index 48c698be1196..f349919d5960 100644
--- a/pkgs/by-name/al/alacritty-theme/package.nix
+++ b/pkgs/by-name/al/alacritty-theme/package.nix
@@ -8,13 +8,13 @@
 
 stdenvNoCC.mkDerivation (self: {
   pname = "alacritty-theme";
-  version = "0-unstable-2025-01-21";
+  version = "0-unstable-2025-01-27";
 
   src = fetchFromGitHub {
     owner = "alacritty";
     repo = "alacritty-theme";
-    rev = "69d07c3bc280add63906a1cebf6be326687bc9eb";
-    hash = "sha256-G8sUu8GD44uqUyQ7sZrgrGxC4IOfhSn++WIc+U67zL0=";
+    rev = "14794c3cc2dc1b4649f8b9b79a8833d2ce5bfd60";
+    hash = "sha256-Bnx72n5rRLvZcA6x+ztUA7BLscDhs2g6dkzMJr6ODzg=";
     sparseCheckout = [ "themes" ];
   };
 
