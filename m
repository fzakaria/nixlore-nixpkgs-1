From: =?utf-8?q?J=C3=B6rg_Thalheim?= <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python-lsp-black: drop empty list
Date: Wed, 10 Apr 2024 07:33:49 +0000
Message-ID: <303044.patch.7a6ef81d9dcc@nixpkgs.nixlore.dev>
In-Reply-To: <303044@nixpkgs.nixlore.dev>
References: <303044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303044/commits/7a6ef81d9dccb361acfff9ea5aa7151738436b0c
X-GitHub-Login: nazarewk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Dixon Sean Low Yan Feng <dixonseanlow@protonmail.com>
---
 pkgs/development/python-modules/python-lsp-black/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/python-lsp-black/default.nix b/pkgs/development/python-modules/python-lsp-black/default.nix
index 3d355491ed8f..20828ac3e38d 100644
--- a/pkgs/development/python-modules/python-lsp-black/default.nix
+++ b/pkgs/development/python-modules/python-lsp-black/default.nix
@@ -37,8 +37,7 @@ buildPythonPackage rec {
       (fetchpatch {
         url = "https://github.com/python-lsp/python-lsp-black/commit/9298585a9d14d25920c33b188d79e820dc98d4a9.patch";
         hash = "sha256-4u0VIS7eidVEiKRW2wc8lJVkJwhzJD/M+uuqmTtiZ7E=";
-      })
-    ++ [ ];
+      });
 
   nativeBuildInputs = [
     setuptools
