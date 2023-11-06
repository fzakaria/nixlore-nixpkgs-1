From: "Swastik" <swstkbaranwal@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] vlang: add delta231 as maintainer
Date: Mon, 06 Nov 2023 16:25:21 +0000
Message-ID: <265874.patch.9b7de1e64237@nixpkgs.nixlore.dev>
In-Reply-To: <265874@nixpkgs.nixlore.dev>
References: <265874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265874/commits/9b7de1e6423738985d92b69742a421fd370c2304
X-GitHub-Login: Delta456
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/vlang/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/vlang/default.nix b/pkgs/development/compilers/vlang/default.nix
index 60aa48d722f2..2a8ea72b9f5b 100644
--- a/pkgs/development/compilers/vlang/default.nix
+++ b/pkgs/development/compilers/vlang/default.nix
@@ -111,7 +111,7 @@ stdenv.mkDerivation {
     homepage = "https://vlang.io/";
     description = "Simple, fast, safe, compiled language for developing maintainable software";
     license = licenses.mit;
-    maintainers = with maintainers; [ Madouura ];
+    maintainers = with maintainers; [ Madouura delta231 ];
     mainProgram = "v";
     platforms = platforms.all;
   };
