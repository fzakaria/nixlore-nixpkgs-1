From: "Viktor Illmer" <1476338+v-ji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] megatools: add maintainer vji
Date: Sun, 09 Feb 2025 11:23:39 +0000
Message-ID: <380603.patch.2012e7dd9cc6@nixpkgs.nixlore.dev>
In-Reply-To: <380603@nixpkgs.nixlore.dev>
References: <380603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380603/commits/2012e7dd9cc6ff3edfa34f69a971e82a9e956a72
X-GitHub-Login: v-ji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/megatools/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/me/megatools/package.nix b/pkgs/by-name/me/megatools/package.nix
index 74fee3d0fb1f..8545e938de66 100644
--- a/pkgs/by-name/me/megatools/package.nix
+++ b/pkgs/by-name/me/megatools/package.nix
@@ -47,7 +47,10 @@ stdenv.mkDerivation rec {
     homepage = "https://xff.cz/megatools/";
     changelog = "https://xff.cz/megatools/builds/NEWS";
     license = licenses.gpl2Plus;
-    maintainers = with maintainers; [ viric ];
+    maintainers = with maintainers; [
+      viric
+      vji
+    ];
     platforms = platforms.unix;
   };
 }
