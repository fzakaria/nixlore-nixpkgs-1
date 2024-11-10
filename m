From: "DOGael" <87737053+DOGamedev5@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] changing the version.nix
Date: Sun, 10 Nov 2024 16:53:02 +0000
Message-ID: <355015.patch.b08d13ae2cf4@nixpkgs.nixlore.dev>
In-Reply-To: <355015@nixpkgs.nixlore.dev>
References: <355015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355015/commits/b08d13ae2cf4b3cbb222cbd892b953b0f1d95371
X-GitHub-Login: DOGamedev5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/godot/3/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/godot/3/default.nix b/pkgs/development/tools/godot/3/default.nix
index c69fcfa57b46..164d5738c504 100644
--- a/pkgs/development/tools/godot/3/default.nix
+++ b/pkgs/development/tools/godot/3/default.nix
@@ -27,7 +27,7 @@
 
 stdenv.mkDerivation (self: {
   pname = "godot3";
-  version = "3.5.2";
+  version = "3.6";
   godotBuildDescription = "X11 tools";
 
   src = fetchFromGitHub {
