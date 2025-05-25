From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] lib/attrsets: fix typo
Date: Sun, 25 May 2025 12:27:26 +0000
Message-ID: <410779.patch.0e6d8315fe08@nixpkgs.nixlore.dev>
In-Reply-To: <410779@nixpkgs.nixlore.dev>
References: <410779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410779/commits/0e6d8315fe08ee53a5d95a5ec77eff98d3c5c42c
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/attrsets.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/attrsets.nix b/lib/attrsets.nix
index 3842ad2cd348..348d1d89b3d8 100644
--- a/lib/attrsets.nix
+++ b/lib/attrsets.nix
@@ -1748,7 +1748,7 @@ rec {
 
   /**
     Get the first of the `outputs` provided by the package, or the default.
-    This function is alligned with `_overrideFirst()` from the `multiple-outputs.sh` setup hook.
+    This function is aligned with `_overrideFirst()` from the `multiple-outputs.sh` setup hook.
     Like `getOutput`, the function is idempotent.
 
     # Inputs
