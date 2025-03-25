From: "Peter A." <ink.splatters@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] teams: fix build on darwin
Date: Tue, 25 Mar 2025 12:16:50 +0000
Message-ID: <393061.patch.5e00ae3117ea@nixpkgs.nixlore.dev>
In-Reply-To: <393061@nixpkgs.nixlore.dev>
References: <393061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393061/commits/5e00ae3117ea9e74dda30a62232c14b26d04f468
X-GitHub-Login: ink-splatters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/teams/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/te/teams/package.nix b/pkgs/by-name/te/teams/package.nix
index 6e52f351c704..5f599fff0f5e 100644
--- a/pkgs/by-name/te/teams/package.nix
+++ b/pkgs/by-name/te/teams/package.nix
@@ -51,7 +51,7 @@ stdenv.mkDerivation {
     zcat < Teams_osx_app.pkg/Payload | cpio -i
   '';
 
-  sourceRoot = "Microsoft\\ Teams.app";
+  sourceRoot = "Microsoft Teams.app";
   dontPatch = true;
   dontConfigure = true;
   dontBuild = true;
