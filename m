From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] msgpack-c: 6.0.2 -> 6.1.0
Date: Tue, 27 Aug 2024 11:37:09 +0000
Message-ID: <337689.patch.616ab8b0058d@nixpkgs.nixlore.dev>
In-Reply-To: <337689@nixpkgs.nixlore.dev>
References: <337689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337689/commits/616ab8b0058d049ba6e2f469fe7cf64832f819be
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/msgpack/msgpack-c/compare/c-6.0.2...c-6.1.0

Changelog: https://github.com/msgpack/msgpack-c/blob/refs/tags/c-6.1.0/CHANGELOG.md
---
 pkgs/development/libraries/msgpack-c/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/msgpack-c/default.nix b/pkgs/development/libraries/msgpack-c/default.nix
index 3d8cae18ace0..103831e7c06b 100644
--- a/pkgs/development/libraries/msgpack-c/default.nix
+++ b/pkgs/development/libraries/msgpack-c/default.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "msgpack-c";
-  version = "6.0.2";
+  version = "6.1.0";
 
   src = fetchFromGitHub {
     owner = "msgpack";
     repo = "msgpack-c";
     rev = "refs/tags/c-${finalAttrs.version}";
-    hash = "sha256-Tjgn9ayyPK1mKA4OBr7/VogSzJwh5RZR5BrMNadfqak=";
+    hash = "sha256-yL1+6w9l1Ccgrh8WXqvHv2yrb9QH+TrHIAFLXGoVuT0=";
   };
 
   strictDeps = true;
