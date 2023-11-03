From: "Matthew Croughan" <matt@croughan.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Update pkgs/development/python-modules/tinygrad/default.nix
Date: Fri, 03 Nov 2023 12:28:51 +0000
Message-ID: <265216.patch.6865c3bc5565@nixpkgs.nixlore.dev>
In-Reply-To: <265216@nixpkgs.nixlore.dev>
References: <265216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265216/commits/6865c3bc5565dca414800b3e17316b5637a71182
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: OTABI Tomoya <tomoya.otabi@gmail.com>
---
 pkgs/development/python-modules/tinygrad/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/tinygrad/default.nix b/pkgs/development/python-modules/tinygrad/default.nix
index 95374a038498..34169ef5b3c1 100644
--- a/pkgs/development/python-modules/tinygrad/default.nix
+++ b/pkgs/development/python-modules/tinygrad/default.nix
@@ -29,6 +29,7 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "You like pytorch? You like micrograd? You love tinygrad";
     homepage = "https://github.com/tinygrad/tinygrad";
+    changelog = "https://github.com/tinygrad/tinygrad/releases/tag/${src.rev}";
     license = licenses.mit;
     maintainers = with maintainers; [ matthewcroughan ];
   };
