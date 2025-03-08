From: "Brandt Keller" <brandt.keller@defenseunicorns.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/16] feat(zarf): add maintainer for zarf
Date: Sat, 08 Mar 2025 19:06:10 +0000
Message-ID: <388272.patch.c25c42b3d251@nixpkgs.nixlore.dev>
In-Reply-To: <388272@nixpkgs.nixlore.dev>
References: <388272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388272/commits/c25c42b3d2515aff2b896b24fa43ba31d5d55431
X-GitHub-Login: brandtkeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Brandt Keller <brandt.keller@defenseunicorns.com>
---
 maintainers/maintainer-list.nix  | 6 ++++++
 pkgs/by-name/za/zarf/package.nix | 2 +-
 2 files changed, 7 insertions(+), 1 deletion(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 50384d58d488..8b7d86e6fa74 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -3425,6 +3425,12 @@
     githubId = 86652;
     name = "Bram Duvigneau";
   };
+  brandtkeller = {
+    email = "brandtkeller@gmail.com";
+    github = "brandtkeller";
+    githubId = "43887158";
+    name = "Brandt Keller"
+  };
   braydenjw = {
     email = "nixpkgs@willenborg.ca";
     github = "braydenjw";
diff --git a/pkgs/by-name/za/zarf/package.nix b/pkgs/by-name/za/zarf/package.nix
index a511dedf697d..40222f419a1f 100644
--- a/pkgs/by-name/za/zarf/package.nix
+++ b/pkgs/by-name/za/zarf/package.nix
@@ -54,7 +54,7 @@ in stdenv.mkDerivation {
     description = "DevSecOps for Air Gap & Limited-Connection Systems. https://zarf.dev";
     homepage = "https://github.com/zarf-dev/zarf";
     license = licenses.asl20;
-    maintainers = with maintainers; [ ragingpastry ];
+    maintainers = with maintainers; [ ragingpastry brandtkeller ];
     platforms = builtins.attrNames urls;
   };
 }
