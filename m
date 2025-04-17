From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cgif: 0.3.2 -> 0.5.0
Date: Thu, 17 Apr 2025 23:53:25 +0000
Message-ID: <399620.patch.099967d16751@nixpkgs.nixlore.dev>
In-Reply-To: <399620@nixpkgs.nixlore.dev>
References: <399620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399620/commits/099967d16751fa111c481a4b328bb338d3402bea
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/dloebl/cgif/compare/refs/tags/v0.3.2...refs/tags/v0.5.0
---
 pkgs/by-name/cg/cgif/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cg/cgif/package.nix b/pkgs/by-name/cg/cgif/package.nix
index dc6fb3dcf885..dddd1d67a1a2 100644
--- a/pkgs/by-name/cg/cgif/package.nix
+++ b/pkgs/by-name/cg/cgif/package.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "cgif";
-  version = "0.3.2";
+  version = "0.5.0";
 
   src = fetchFromGitHub {
     owner = "dloebl";
     repo = "cgif";
-    rev = "V${finalAttrs.version}";
-    sha256 = "sha256-FvqpToIVYblpuRWeEaUA8MA2Bnp9dpqGquylnXevhX4=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-i8xngmVhRCGkczY3NzomLkXj+iqPb81lvLn6dXsByYs=";
   };
 
   nativeBuildInputs = [
