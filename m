From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] xfce.orage: 4.20.0 -> 4.20.1
Date: Fri, 28 Mar 2025 13:47:29 +0000
Message-ID: <394009.patch.b887c2109ee3@nixpkgs.nixlore.dev>
In-Reply-To: <394009@nixpkgs.nixlore.dev>
References: <394009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394009/commits/b887c2109ee39fabf4d431a4f230b2c89e14f673
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.xfce.org/apps/orage/-/compare/orage-4.20.0...orage-4.20.1
---
 pkgs/desktops/xfce/applications/orage/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/desktops/xfce/applications/orage/default.nix b/pkgs/desktops/xfce/applications/orage/default.nix
index 811150041a25..fe64709b1631 100644
--- a/pkgs/desktops/xfce/applications/orage/default.nix
+++ b/pkgs/desktops/xfce/applications/orage/default.nix
@@ -13,9 +13,9 @@
 mkXfceDerivation {
   category = "apps";
   pname = "orage";
-  version = "4.20.0";
+  version = "4.20.1";
 
-  sha256 = "sha256-VaabhMRgH/q9HiFXBPQ90HbMLW21BXTvZtxd8bhYYnw=";
+  sha256 = "sha256-WdvqsgHfhJ2sk4vQ75m1zmWjefJBJdDKH8E0GA4fCNg=";
 
   buildInputs = [
     glib
