From: "Swastik" <swstkbaranwal@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] vlang: add delta231 as maintainer
Date: Sat, 04 Nov 2023 20:15:27 +0000
Message-ID: <265516.patch.8133112806ad@nixpkgs.nixlore.dev>
In-Reply-To: <265516@nixpkgs.nixlore.dev>
References: <265516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265516/commits/8133112806ad68e89bd89cf37f61a998e84c9263
X-GitHub-Login: Delta456
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/vlang/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/vlang/default.nix b/pkgs/development/compilers/vlang/default.nix
index 60aa48d722f2..2bd3eee18f99 100644
--- a/pkgs/development/compilers/vlang/default.nix
+++ b/pkgs/development/compilers/vlang/default.nix
@@ -111,7 +111,7 @@ stdenv.mkDerivation {
     homepage = "https://vlang.io/";
     description = "Simple, fast, safe, compiled language for developing maintainable software";
     license = licenses.mit;
-    maintainers = with maintainers; [ Madouura ];
+    maintainers = with maintainers; [ Madouura delta231];
     mainProgram = "v";
     platforms = platforms.all;
   };
