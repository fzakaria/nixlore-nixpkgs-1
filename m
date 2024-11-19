From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 058/100] mvfst: add emily to maintainers
Date: Tue, 19 Nov 2024 15:14:11 +0000
Message-ID: <357299.patch.75325343aa78@nixpkgs.nixlore.dev>
In-Reply-To: <357299@nixpkgs.nixlore.dev>
References: <357299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357299/commits/75325343aa782583e54e97196f96d286c67dd820
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit fef1275d9bdb171b189364ad6e26f9f478ab7389)
---
 pkgs/by-name/mv/mvfst/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/mv/mvfst/package.nix b/pkgs/by-name/mv/mvfst/package.nix
index b551e0e7fcf8..9224a2d4ebc1 100644
--- a/pkgs/by-name/mv/mvfst/package.nix
+++ b/pkgs/by-name/mv/mvfst/package.nix
@@ -141,6 +141,9 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/facebook/mvfst";
     license = lib.licenses.mit;
     platforms = lib.platforms.unix;
-    maintainers = with lib.maintainers; [ ris ];
+    maintainers = with lib.maintainers; [
+      ris
+      emily
+    ];
   };
 })
