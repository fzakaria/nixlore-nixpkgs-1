From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Apply suggestions from code review
Date: Wed, 21 Aug 2024 20:19:43 +0000
Message-ID: <336396.patch.c90e16241c5c@nixpkgs.nixlore.dev>
In-Reply-To: <336396@nixpkgs.nixlore.dev>
References: <336396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336396/commits/c90e16241c5c300c9f094c492163b07a4a9cb5d0
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Arne Keller <arne.keller@posteo.de>
---
 pkgs/by-name/pt/ptext/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/pt/ptext/package.nix b/pkgs/by-name/pt/ptext/package.nix
index 362ddd7be961..acd675dd5043 100644
--- a/pkgs/by-name/pt/ptext/package.nix
+++ b/pkgs/by-name/pt/ptext/package.nix
@@ -26,10 +26,11 @@ stdenv.mkDerivation {
   preInstall = "mkdir -p $out/{bin,share/man/man1}";
 
   meta = {
-    description = "Nano like text editor built with pure C ";
+    description = "Nano like text editor built with pure C";
     homepage = "https://github.com/proh14/ptext";
     license = lib.licenses.bsd2;
     maintainers = with lib.maintainers; [ sigmanificient ];
     platforms = lib.platforms.linux;
+    mainProgram = "ptext";
   };
 }
