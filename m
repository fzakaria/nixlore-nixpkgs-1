From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] geoclock: remove finalAttrs.pname and hardcode
Date: Mon, 02 Jun 2025 19:57:05 +0000
Message-ID: <413353.patch.9606441731ca@nixpkgs.nixlore.dev>
In-Reply-To: <413353@nixpkgs.nixlore.dev>
References: <413353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413353/commits/9606441731caf8c5990ad766d35feb37da859b93
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ge/geoclock/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ge/geoclock/package.nix b/pkgs/by-name/ge/geoclock/package.nix
index d8718f34a680..b4325ed4f7b3 100644
--- a/pkgs/by-name/ge/geoclock/package.nix
+++ b/pkgs/by-name/ge/geoclock/package.nix
@@ -20,7 +20,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   };
 
   cargoHash = "sha256-7mApZj3Ksy8Av0W+0+UZQCkH281bSBd4xo8/7JowmHs=";
-  cargoDepsName = finalAttrs.pname;
+  cargoDepsName = "geoclock";
 
   meta = {
     description = "Displays time as calculated by your longitude";
