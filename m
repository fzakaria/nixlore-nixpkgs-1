From: "Mattys Gervais" <48138387+liperium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] godot_4: change package naming
Date: Mon, 30 Oct 2023 02:12:39 +0000
Message-ID: <264283.patch.8603d744a480@nixpkgs.nixlore.dev>
In-Reply-To: <264283@nixpkgs.nixlore.dev>
References: <264283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264283/commits/8603d744a480083e82ea743eda73c6990fed3bc4
X-GitHub-Login: liperium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Change the package naming scheme to reflect the hierarchical approach from godot3 to have multiple derivatives (godot3-mono/headless).
---
 pkgs/development/tools/godot/4/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/godot/4/default.nix b/pkgs/development/tools/godot/4/default.nix
index 986d2d7745f3..20daf0c4f473 100644
--- a/pkgs/development/tools/godot/4/default.nix
+++ b/pkgs/development/tools/godot/4/default.nix
@@ -42,7 +42,7 @@ let
     else "${k}=${builtins.toJSON v}");
 in
 stdenv.mkDerivation rec {
-  pname = "godot";
+  pname = "godot4";
   version = "4.1.1";
   commitHash = "bd6af8e0ea69167dd0627f3bd54f9105bda0f8b5";
 
