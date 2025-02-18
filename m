From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] alacritty-theme: 0-unstable-2025-01-27 -> 0-unstable-2025-02-16
Date: Tue, 18 Feb 2025 19:38:13 +0000
Message-ID: <383169.patch.f2894a1362eb@nixpkgs.nixlore.dev>
In-Reply-To: <383169@nixpkgs.nixlore.dev>
References: <383169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383169/commits/f2894a1362ebcd43c17d90059f13220d44b545a8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/al/alacritty-theme/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/al/alacritty-theme/package.nix b/pkgs/by-name/al/alacritty-theme/package.nix
index f349919d5960..c89b786fb049 100644
--- a/pkgs/by-name/al/alacritty-theme/package.nix
+++ b/pkgs/by-name/al/alacritty-theme/package.nix
@@ -8,13 +8,13 @@
 
 stdenvNoCC.mkDerivation (self: {
   pname = "alacritty-theme";
-  version = "0-unstable-2025-01-27";
+  version = "0-unstable-2025-02-16";
 
   src = fetchFromGitHub {
     owner = "alacritty";
     repo = "alacritty-theme";
-    rev = "14794c3cc2dc1b4649f8b9b79a8833d2ce5bfd60";
-    hash = "sha256-Bnx72n5rRLvZcA6x+ztUA7BLscDhs2g6dkzMJr6ODzg=";
+    rev = "082983da8e4811f3a6ddc0c54a161f2a89011c8e";
+    hash = "sha256-FeZdkmYEHihTWWPhvDq257r91L9iVU0heIZXAOp3XQo=";
     sparseCheckout = [ "themes" ];
   };
 
