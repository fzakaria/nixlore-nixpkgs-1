From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zvbi: 0.2.42-unstable-2024-03-21 -> 0.2.42-unstable-2024-11-29
Date: Fri, 29 Nov 2024 21:16:26 +0000
Message-ID: <360234.patch.ebc7e99684fd@nixpkgs.nixlore.dev>
In-Reply-To: <360234@nixpkgs.nixlore.dev>
References: <360234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360234/commits/ebc7e99684fd14781091c46e88e5e9c5c80b19b9
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes building for musl.
---
 pkgs/by-name/zv/zvbi/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/zv/zvbi/package.nix b/pkgs/by-name/zv/zvbi/package.nix
index 47ca1e078b73..100d4ee3e646 100644
--- a/pkgs/by-name/zv/zvbi/package.nix
+++ b/pkgs/by-name/zv/zvbi/package.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "zvbi";
-  version = "0.2.42-unstable-2024-03-21";
+  version = "0.2.42-unstable-2024-11-29";
 
   src = fetchFromGitHub {
     owner = "zapping-vbi";
     repo = "zvbi";
-    rev = "a48ab3a0d72efe9968ebafa34c425c892e4afa50";
-    hash = "sha256-1VTTNfXZ12hJWiW+M1WsE8H/PejrJsT/E2RHZ3OSIC8=";
+    rev = "f3aca6cb9eaf2b4f1fd28e94563db4773b98dfca";
+    hash = "sha256-SG+MXauK4bZ1IMxklVt5R2y864Zs3MjGtpfN4np7xiE=";
   };
 
   nativeBuildInputs = [
