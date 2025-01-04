From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/40] taler-wallet-core: replace `git` with `gitMinimal`
Date: Sat, 04 Jan 2025 16:35:07 +0000
Message-ID: <370895.patch.b24319726a94@nixpkgs.nixlore.dev>
In-Reply-To: <370895@nixpkgs.nixlore.dev>
References: <370895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370895/commits/b24319726a948e4707015eae2bfe8d096cd8b5ee
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/taler-wallet-core/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ta/taler-wallet-core/package.nix b/pkgs/by-name/ta/taler-wallet-core/package.nix
index 0d2330553fb2..9a2fd68d2894 100644
--- a/pkgs/by-name/ta/taler-wallet-core/package.nix
+++ b/pkgs/by-name/ta/taler-wallet-core/package.nix
@@ -10,7 +10,7 @@
   nodejs,
   pnpm,
   python3,
-  git,
+  gitMinimal,
   jq,
   zip,
 }:
@@ -49,7 +49,7 @@ stdenv.mkDerivation (finalAttrs: {
     customPython
     nodejs
     pnpm.configHook
-    git
+    gitMinimal
     jq
     zip
   ];
