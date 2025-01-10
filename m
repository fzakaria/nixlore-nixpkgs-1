From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 087/100] fizz: 2024.12.09.00 -> 2025.01.06.00
Date: Fri, 10 Jan 2025 23:23:45 +0000
Message-ID: <372782.patch.71658f5160f9@nixpkgs.nixlore.dev>
In-Reply-To: <372782@nixpkgs.nixlore.dev>
References: <372782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372782/commits/71658f5160f9ad8785c29c569cea021dcbffcf03
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/facebookincubator/fizz/compare/refs/tags/v2024.12.09.00...v2025.01.06.00

Changelog: https://github.com/facebookincubator/fizz/releases/tag/v2025.01.06.00
---
 pkgs/by-name/fi/fizz/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fi/fizz/package.nix b/pkgs/by-name/fi/fizz/package.nix
index 5698813aeeac..7079baf88e2a 100644
--- a/pkgs/by-name/fi/fizz/package.nix
+++ b/pkgs/by-name/fi/fizz/package.nix
@@ -26,7 +26,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "fizz";
-  version = "2024.12.09.00";
+  version = "2025.01.06.00";
 
   outputs = [
     "bin"
@@ -38,7 +38,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "facebookincubator";
     repo = "fizz";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-fdaNIGndj3tCbMHE+nVtw+aTxrlaftz6gs9VFs1ANqs=";
+    hash = "sha256-ENMWP4CkJHe6Z0qsRNkmgw8NcYQvduAs7jIZLwirsCs=";
   };
 
   nativeBuildInputs = [
