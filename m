From: "James Landrein" <github@j4m3s.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] castnow: make meta.hostname a proper URL
Date: Mon, 12 Feb 2024 23:20:55 +0000
Message-ID: <288411.patch.31d0fedb4066@nixpkgs.nixlore.dev>
In-Reply-To: <288411@nixpkgs.nixlore.dev>
References: <288411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288411/commits/31d0fedb40663160fc47ce7a54adee59e2966e50
X-GitHub-Login: j4m3s-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/castnow/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/networking/castnow/default.nix b/pkgs/tools/networking/castnow/default.nix
index 43a15a2c1c10..93f14b22888c 100644
--- a/pkgs/tools/networking/castnow/default.nix
+++ b/pkgs/tools/networking/castnow/default.nix
@@ -20,7 +20,7 @@ buildNpmPackage rec {
 
   meta = {
     description = "Command-line Chromecast player";
-    homepage = "commandline chromecast player";
+    homepage = "https://github.com/${src.owner}/${src.repo}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ ];
   };
