From: "Peter Ingram" <p.ingram@mrx.technology>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] fixes teams install issue - darwin
Date: Tue, 07 Jan 2025 09:51:11 +0000
Message-ID: <371744.patch.9209cbb6a55b@nixpkgs.nixlore.dev>
In-Reply-To: <371744@nixpkgs.nixlore.dev>
References: <371744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371744/commits/9209cbb6a55b602177de74a3b46ae370ccf2f1a6
X-GitHub-Login: peteringram0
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
