From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bstone: 1.2.12 -> 1.2.13
Date: Sat, 14 Dec 2024 18:58:52 +0000
Message-ID: <365232.patch.185f87f5403f@nixpkgs.nixlore.dev>
In-Reply-To: <365232@nixpkgs.nixlore.dev>
References: <365232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365232/commits/185f87f5403f19264a8f0ba5be7b8ab3da86e44e
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bs/bstone/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/bs/bstone/package.nix b/pkgs/by-name/bs/bstone/package.nix
index 5ac23cb98b21..e5f98c653ad5 100644
--- a/pkgs/by-name/bs/bstone/package.nix
+++ b/pkgs/by-name/bs/bstone/package.nix
@@ -1,21 +1,21 @@
 {
   lib,
+  stdenv,
   fetchFromGitHub,
   cmake,
-  gcc12Stdenv,
   SDL2,
   libGL,
 }:
 
-gcc12Stdenv.mkDerivation (finalAttrs: {
+stdenv.mkDerivation (finalAttrs: {
   pname = "bstone";
-  version = "1.2.12";
+  version = "1.2.13";
 
   src = fetchFromGitHub {
     owner = "bibendovsky";
     repo = "bstone";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-wtW595cSoVTZaVykxOkJViNs3OmuIch9nA5s1SqwbJo=";
+    hash = "sha256-jK40/FdC11SWe2Vmh6cbNTxPeM1vrAveEtUWoiAh+jc=";
   };
 
   nativeBuildInputs = [
