From: "luftmensch-luftmensch" <valentinobocchetti59@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] lite-xl: add luftmensch-luftmensc as maintainer
Date: Mon, 09 Jun 2025 19:43:02 +0000
Message-ID: <415395.patch.8b36963ea7a4@nixpkgs.nixlore.dev>
In-Reply-To: <415395@nixpkgs.nixlore.dev>
References: <415395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415395/commits/8b36963ea7a44746127b200ebcf3b25b4cee864b
X-GitHub-Login: luftmensch-luftmensch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/lite-xl/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/lite-xl/package.nix b/pkgs/by-name/li/lite-xl/package.nix
index a56c65d28dee..ae762f4edb66 100644
--- a/pkgs/by-name/li/lite-xl/package.nix
+++ b/pkgs/by-name/li/lite-xl/package.nix
@@ -49,7 +49,10 @@ stdenv.mkDerivation {
     description = "Lightweight text editor written in Lua";
     homepage = "https://github.com/lite-xl/lite-xl";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ sefidel ];
+    maintainers = with lib.maintainers; [
+      luftmensch-luftmensch
+      sefidel
+    ];
     platforms = lib.platforms.unix;
     mainProgram = "lite-xl";
   };
