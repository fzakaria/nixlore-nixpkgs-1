From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] dbus-broker: add myself as maintainer
Date: Mon, 16 Jun 2025 21:48:18 +0000
Message-ID: <417365.patch.e4d198a47c6a@nixpkgs.nixlore.dev>
In-Reply-To: <417365@nixpkgs.nixlore.dev>
References: <417365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417365/commits/e4d198a47c6ae79dbe7575a8890dc97598d0caa7
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/db/dbus-broker/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/db/dbus-broker/package.nix b/pkgs/by-name/db/dbus-broker/package.nix
index d3e68660b94b..957da1e878b3 100644
--- a/pkgs/by-name/db/dbus-broker/package.nix
+++ b/pkgs/by-name/db/dbus-broker/package.nix
@@ -13,7 +13,10 @@
 
 let
   meta = {
-    maintainers = with lib.maintainers; [ peterhoeg ];
+    maintainers = with lib.maintainers; [
+      peterhoeg
+      rvdp
+    ];
     platforms = lib.platforms.linux;
   };
 
