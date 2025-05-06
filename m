From: "stas-badzi" <151390437+stas-badzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/23] doas-keepenv: refactor
Date: Tue, 06 May 2025 17:25:48 +0000
Message-ID: <404690.patch.7a486385e0d4@nixpkgs.nixlore.dev>
In-Reply-To: <404690@nixpkgs.nixlore.dev>
References: <404690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404690/commits/7a486385e0d4d072829b2ff4a96c934da173bc88
X-GitHub-Login: stas-badzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/doas-keepenv/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/do/doas-keepenv/package.nix b/pkgs/by-name/do/doas-keepenv/package.nix
index 58c035daf021..a629c71c6dbf 100644
--- a/pkgs/by-name/do/doas-keepenv/package.nix
+++ b/pkgs/by-name/do/doas-keepenv/package.nix
@@ -41,7 +41,7 @@ stdenv.mkDerivation {
   '';
 
   meta = {
-    description = "A bash script for running the doas command with keeping environment variables";
+    description = "A bash script for running the doas command while keeping environment variables";
     homepage = "https://github.com/stas-badzi/doas-keepenv";
     mainProgram = "doas-keepenv";
     license = lib.licenses.mit;
