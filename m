From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xrgears: 1.0.1-unstable-2024-07-09 -> 1.0.1-unstable-2025-03-03
Date: Mon, 03 Mar 2025 23:08:23 +0000
Message-ID: <386863.patch.09f3201f97fc@nixpkgs.nixlore.dev>
In-Reply-To: <386863@nixpkgs.nixlore.dev>
References: <386863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386863/commits/09f3201f97fc39123b47b3391ae14be1e9098d07
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 5b2724bf523d7dc7752943fb25a63174deae7480)
---
 pkgs/by-name/xr/xrgears/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/xr/xrgears/package.nix b/pkgs/by-name/xr/xrgears/package.nix
index 96737ae7972e..ba4a18923624 100644
--- a/pkgs/by-name/xr/xrgears/package.nix
+++ b/pkgs/by-name/xr/xrgears/package.nix
@@ -20,14 +20,14 @@
 
 stdenv.mkDerivation {
   pname = "xrgears";
-  version = "1.0.1-unstable-2024-07-09";
+  version = "1.0.1-unstable-2025-03-03";
 
   src = fetchFromGitLab {
     domain = "gitlab.freedesktop.org";
     owner = "monado";
     repo = "demos/xrgears";
-    rev = "9cabbd34b1f60f27402a9a50fc260f77a41b835b";
-    sha256 = "sha256-9VV1zAOZKkl1zzjnsQQQOINi+T+wpbltdWpJ/d66+cM=";
+    rev = "caa21e13c2de83d33fb617c8f9b70a0d77c82453";
+    sha256 = "sha256-VAcH+3yokDnUbFYldQOrkUi+WgcTnk6gBeKScyAyv6c=";
   };
 
   nativeBuildInputs = [
