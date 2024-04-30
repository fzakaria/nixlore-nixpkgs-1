From: "Kyle Carberry" <kyle@carberry.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos/tests/coder: sync maintainers to coder package
Date: Tue, 30 Apr 2024 01:01:17 +0000
Message-ID: <307867.patch.e307a2e8e2b3@nixpkgs.nixlore.dev>
In-Reply-To: <307867@nixpkgs.nixlore.dev>
References: <307867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307867/commits/e307a2e8e2b3939e42849ceb9fd92f2128ec5560
X-GitHub-Login: kylecarbs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/coder.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/nixos/tests/coder.nix b/nixos/tests/coder.nix
index 12813827284b..fd1fa0cc3031 100644
--- a/nixos/tests/coder.nix
+++ b/nixos/tests/coder.nix
@@ -1,8 +1,6 @@
 import ./make-test-python.nix ({ pkgs, ... }: {
   name = "coder";
-  meta = with pkgs.lib.maintainers; {
-    maintainers = [ shyim ghuntley ];
-  };
+  meta.maintainers = pkgs.coder.meta.maintainers;
 
   nodes.machine =
     { pkgs, ... }:
