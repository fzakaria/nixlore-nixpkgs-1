From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] q2pro: 0-unstable-2025-03-08 -> 0-unstable-2025-03-20
Date: Fri, 21 Mar 2025 11:05:31 +0000
Message-ID: <391814.patch.648825e6720a@nixpkgs.nixlore.dev>
In-Reply-To: <391814@nixpkgs.nixlore.dev>
References: <391814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391814/commits/648825e6720a9fabd49d0c1662e5db9a30afdf02
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/q2/q2pro/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/q2/q2pro/package.nix b/pkgs/by-name/q2/q2pro/package.nix
index 72f5706e52ae..c73d7a6e7d58 100644
--- a/pkgs/by-name/q2/q2pro/package.nix
+++ b/pkgs/by-name/q2/q2pro/package.nix
@@ -30,18 +30,18 @@
 
 stdenv.mkDerivation (finalAttrs: rec {
   pname = "q2pro";
-  version = "0-unstable-2025-03-08";
+  version = "0-unstable-2025-03-20";
 
   src = fetchFromGitHub {
     owner = "skullernet";
     repo = "q2pro";
-    rev = "700559cd4669c1e2f899a4eae869395c33dd4933";
-    hash = "sha256-zJYEeVPyppVISjKC0L8zfjfoG0c8TjmSAML4gPryT0A=";
+    rev = "ef4001c596344aea179fc673a07de53fc0ab6a9d";
+    hash = "sha256-PTNxh7UGKT1GZk8Rbub2l6EBLBy+n46AiS4BAyDALX8=";
   };
 
   # build date and rev number is displayed in the game's console
-  revCount = "3697"; # git rev-list --count ${src.rev}
-  SOURCE_DATE_EPOCH = "1741434552"; # git show -s --format=%ct ${src.rev}
+  revCount = "3724"; # git rev-list --count ${src.rev}
+  SOURCE_DATE_EPOCH = "1742479264"; # git show -s --format=%ct ${src.rev}
 
   nativeBuildInputs =
     [
