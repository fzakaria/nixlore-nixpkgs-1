From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fstl: 0.10.0 -> 0.11.0
Date: Thu, 23 Jan 2025 02:08:38 +0000
Message-ID: <375969.patch.d175238731d9@nixpkgs.nixlore.dev>
In-Reply-To: <375969@nixpkgs.nixlore.dev>
References: <375969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375969/commits/d175238731d9f984bee6adbb4a3b69b555b36db0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/fstl/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/graphics/fstl/default.nix b/pkgs/applications/graphics/fstl/default.nix
index 68f55c84c571..f58b7b7c6365 100644
--- a/pkgs/applications/graphics/fstl/default.nix
+++ b/pkgs/applications/graphics/fstl/default.nix
@@ -8,7 +8,7 @@
 
 mkDerivation rec {
   pname = "fstl";
-  version = "0.10.0";
+  version = "0.11.0";
 
   nativeBuildInputs = [ cmake ];
 
@@ -25,7 +25,7 @@ mkDerivation rec {
     owner = "fstl-app";
     repo = "fstl";
     rev = "v" + version;
-    hash = "sha256-z2X78GW/IeiPCnwkeLBCLjILhfMe2sT3V9Gbw4TSf4c=";
+    hash = "sha256-6V1L5aUZQl4zAkXD7yY8Ap0+QXgogQNxaTyZAxHFqM4=";
   };
 
   meta = with lib; {
