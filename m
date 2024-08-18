From: "mbeansan" <46749229+ZanovelloAlberto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Update grammar.nix
Date: Sun, 18 Aug 2024 14:58:59 +0000
Message-ID: <335626.patch.903dbdd86b04@nixpkgs.nixlore.dev>
In-Reply-To: <335626@nixpkgs.nixlore.dev>
References: <335626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335626/commits/903dbdd86b04a8ef3652dfc7f7fd5cab8f015f57
X-GitHub-Login: ZanovelloAlberto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/issues/335624
---
 pkgs/development/tools/parsing/tree-sitter/grammar.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/parsing/tree-sitter/grammar.nix b/pkgs/development/tools/parsing/tree-sitter/grammar.nix
index ce46e3623bae..2a13b54c74ca 100644
--- a/pkgs/development/tools/parsing/tree-sitter/grammar.nix
+++ b/pkgs/development/tools/parsing/tree-sitter/grammar.nix
@@ -52,7 +52,7 @@ stdenv.mkDerivation ({
   installPhase = ''
     runHook preInstall
     mkdir $out
-    mv parser $out/
+    mv parser $out/parser.so
     if [[ -d queries ]]; then
       cp -r queries $out
     fi
