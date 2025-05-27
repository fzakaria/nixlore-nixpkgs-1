From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/18] solarus: update license
Date: Tue, 27 May 2025 16:22:50 +0000
Message-ID: <411457.patch.b5d0791022e5@nixpkgs.nixlore.dev>
In-Reply-To: <411457@nixpkgs.nixlore.dev>
References: <411457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411457/commits/b5d0791022e5e59d2fb930988b7b243e957486d5
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Marcin Serwin <marcin@serwin.dev>
---
 pkgs/by-name/so/solarus/package.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/so/solarus/package.nix b/pkgs/by-name/so/solarus/package.nix
index 1004cfeb0179..ba04f1f8d257 100644
--- a/pkgs/by-name/so/solarus/package.nix
+++ b/pkgs/by-name/so/solarus/package.nix
@@ -71,7 +71,13 @@ stdenv.mkDerivation (finalAttrs: {
     '';
     homepage = "https://www.solarus-games.org";
     mainProgram = "solarus-run";
-    license = lib.licenses.gpl3;
+    license = with lib.licenses; [
+      # code
+      gpl3Plus
+      # assets
+      cc-by-sa-30
+      cc-by-sa-40
+    ];
     maintainers = [ ];
     platforms = lib.platforms.linux;
   };
