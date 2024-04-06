From: "binarycat" <binarycat@envs.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fetchurl: add codemirror.dlang.org to the list of dub mirrors
Date: Sat, 06 Apr 2024 00:52:31 +0000
Message-ID: <301963.patch.0d1081b56821@nixpkgs.nixlore.dev>
In-Reply-To: <301963@nixpkgs.nixlore.dev>
References: <301963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301963/commits/0d1081b568212d2a67ddfd61dd4374a402985ff1
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

code.dlang.org actually went down recently, hopefully this should
make that a bit less likely to happen in the future.
---
 pkgs/build-support/fetchurl/mirrors.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/build-support/fetchurl/mirrors.nix b/pkgs/build-support/fetchurl/mirrors.nix
index a7e697c55215..e192c650a4dd 100644
--- a/pkgs/build-support/fetchurl/mirrors.nix
+++ b/pkgs/build-support/fetchurl/mirrors.nix
@@ -315,6 +315,7 @@
   # D DUB
   dub = [
     "https://code.dlang.org/packages/"
+    "https://codemirror.dlang.org/packages/"
   ];
 
   # Haskell Hackage
