From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] ghc_filesystem: add getchoo to maintainers
Date: Sun, 17 Nov 2024 16:17:59 +0000
Message-ID: <356746.patch.5435408b0b71@nixpkgs.nixlore.dev>
In-Reply-To: <356746@nixpkgs.nixlore.dev>
References: <356746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356746/commits/5435408b0b7131ed02d7c2ae0b121f1ac32b80af
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 1a7fedcbe57383be08a9010aa3301b038a0e4d63)
---
 pkgs/by-name/gh/ghc_filesystem/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/gh/ghc_filesystem/package.nix b/pkgs/by-name/gh/ghc_filesystem/package.nix
index d823cc9fb6f8..ff9d9c351d8f 100644
--- a/pkgs/by-name/gh/ghc_filesystem/package.nix
+++ b/pkgs/by-name/gh/ghc_filesystem/package.nix
@@ -31,6 +31,9 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/gulrak/filesystem";
     changelog = "https://github.com/gulrak/filesystem/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ bbjubjub ];
+    maintainers = with lib.maintainers; [
+      bbjubjub
+      getchoo
+    ];
   };
 })
