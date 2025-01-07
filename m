From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/14] correct comment
Date: Tue, 07 Jan 2025 00:18:05 +0000
Message-ID: <371613.patch.9537414702e2@nixpkgs.nixlore.dev>
In-Reply-To: <371613@nixpkgs.nixlore.dev>
References: <371613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371613/commits/9537414702e29dfb08ca857f50c1ec750b923231
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/poc/foo-ext/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/poc/foo-ext/package.nix b/pkgs/poc/foo-ext/package.nix
index 4cf76a16d63a..83452ebf9484 100644
--- a/pkgs/poc/foo-ext/package.nix
+++ b/pkgs/poc/foo-ext/package.nix
@@ -56,6 +56,6 @@
 
       stdenv = finalAttrs.__pkgs.stdenvNoCC; # we could have overwritten it on higher layers btw
 
-      x = prevAttrs; # prevAttrs is layer2 here
+      x = prevAttrs; # prevAttrs is the previous version of layer1
     }
   )
