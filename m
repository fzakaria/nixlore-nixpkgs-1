From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Return cross pkgs for testing
Date: Tue, 10 Sep 2024 17:51:29 +0000
Message-ID: <341068.patch.fed8cfb6f263@nixpkgs.nixlore.dev>
In-Reply-To: <341068@nixpkgs.nixlore.dev>
References: <341068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341068/commits/fed8cfb6f263db2108c138543af955359270f571
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/default.nix b/pkgs/top-level/default.nix
index 5c224802d5bf..afc5bbe7ef5f 100644
--- a/pkgs/top-level/default.nix
+++ b/pkgs/top-level/default.nix
@@ -141,4 +141,4 @@ in let
 
   pkgs = boot stages;
 
-in checked pkgs
+in (checked pkgs).pkgsCross.aarch64-multiplatform
