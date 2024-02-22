From: "Mario Rodas" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] chez: remove meta.badPlatforms
Date: Thu, 22 Feb 2024 01:00:51 +0000
Message-ID: <290523.patch.2a58797444db@nixpkgs.nixlore.dev>
In-Reply-To: <290523@nixpkgs.nixlore.dev>
References: <290523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290523/commits/2a58797444db810cc091aada159fed626c1fb53e
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/chez/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/compilers/chez/default.nix b/pkgs/development/compilers/chez/default.nix
index 9a8338f06730..c0448a7e6d4f 100644
--- a/pkgs/development/compilers/chez/default.nix
+++ b/pkgs/development/compilers/chez/default.nix
@@ -69,7 +69,6 @@ stdenv.mkDerivation (finalAttrs: {
     license      = lib.licenses.asl20;
     maintainers  = with lib.maintainers; [ thoughtpolice ];
     platforms    = lib.platforms.unix;
-    badPlatforms = [ "aarch64-linux" "aarch64-darwin" ];
     mainProgram  = "scheme";
   };
 })
