From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lutok: 0.4 -> 0.5
Date: Wed, 11 Dec 2024 21:33:30 +0000
Message-ID: <364372.patch.cfc10a0601e6@nixpkgs.nixlore.dev>
In-Reply-To: <364372@nixpkgs.nixlore.dev>
References: <364372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364372/commits/cfc10a0601e65ced6c0e1259bddfe1a6e55c3f4e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lu/lutok/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/lu/lutok/package.nix b/pkgs/by-name/lu/lutok/package.nix
index 144854abb9e4..9e191e81f999 100644
--- a/pkgs/by-name/lu/lutok/package.nix
+++ b/pkgs/by-name/lu/lutok/package.nix
@@ -36,7 +36,7 @@ lib.fix (
   in
   stdenv.mkDerivation (finalAttrs: {
     pname = "lutok";
-    version = "0.4";
+    version = "0.5";
 
     outputs = [
       "out"
@@ -47,7 +47,7 @@ lib.fix (
       owner = "freebsd";
       repo = "lutok";
       rev = "lutok-${finalAttrs.version}";
-      hash = "sha256-awAFxx9q8dZ6JO1/mShjhJnOPTLn1wCT4VrB4rlgWyg=";
+      hash = "sha256-HVGMmVVSVTb1zkM6kzrleTgi52x4CF0O2Za52N/f26c=";
     };
 
     strictDeps = true;
