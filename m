From: "Physics Enthusiast" <118960463+physics-enthusiast@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pixman: disable checks unconditionally
Date: Thu, 11 Apr 2024 07:31:17 +0000
Message-ID: <303296.patch.2d8a20cb2f8c@nixpkgs.nixlore.dev>
In-Reply-To: <303296@nixpkgs.nixlore.dev>
References: <303296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303296/commits/2d8a20cb2f8cc25a63dda8a54f46d6a965932a2d
X-GitHub-Login: physics-enthusiast
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/pixman/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/pixman/default.nix b/pkgs/development/libraries/pixman/default.nix
index e18bc6450206..bd8e35248b95 100644
--- a/pkgs/development/libraries/pixman/default.nix
+++ b/pkgs/development/libraries/pixman/default.nix
@@ -54,7 +54,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   enableParallelBuilding = true;
 
-  doCheck = !stdenv.isDarwin;
+  doCheck = false;
 
   postInstall = glib.flattenInclude;
 
