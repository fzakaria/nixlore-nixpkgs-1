From: "Mattys Gervais" <mattysgervais@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] godot_4: change package naming
Date: Mon, 01 Apr 2024 14:37:30 +0000
Message-ID: <300712.patch.0532932c8618@nixpkgs.nixlore.dev>
In-Reply-To: <300712@nixpkgs.nixlore.dev>
References: <300712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300712/commits/0532932c8618a51fb92ab6b6005a4b11badb0a52
X-GitHub-Login: liperium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/godot/4/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/godot/4/default.nix b/pkgs/development/tools/godot/4/default.nix
index 50cdeb857245..29cc7543e37f 100644
--- a/pkgs/development/tools/godot/4/default.nix
+++ b/pkgs/development/tools/godot/4/default.nix
@@ -42,7 +42,7 @@ let
     else "${k}=${builtins.toJSON v}");
 in
 stdenv.mkDerivation rec {
-  pname = "godot";
+  pname = "godot4";
   version = "4.2.1-stable";
   commitHash = "b09f793f564a6c95dc76acc654b390e68441bd01";
 
