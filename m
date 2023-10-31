From: "Alexander Groleau" <source@proof.construction>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib/fixed-points.nix: correct typo
Date: Tue, 31 Oct 2023 18:47:16 +0000
Message-ID: <264647.patch.b7e69faf1d25@nixpkgs.nixlore.dev>
In-Reply-To: <264647@nixpkgs.nixlore.dev>
References: <264647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264647/commits/b7e69faf1d256ce5a661e2cbab6a72f075d87f21
X-GitHub-Login: proofconstruction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Corrects a minor typo in the description of `fix`; namely that `fix` allows factoring out syntactic recursion from another function.
---
 lib/fixed-points.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/fixed-points.nix b/lib/fixed-points.nix
index 3444e95e15ad..3b5fdc9e8ea1 100644
--- a/lib/fixed-points.nix
+++ b/lib/fixed-points.nix
@@ -45,7 +45,7 @@ rec {
     }
     ```
 
-    This is where `fix` comes in, it contains the syntactic that's not in `f` anymore.
+    This is where `fix` comes in, it contains the syntactic recursion that's not in `f` anymore.
 
     ```nix
     nix-repl> fix = f:
