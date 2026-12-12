From: "Mikhail Marasanov" <mihamar2005@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] hammer-editor: strictDeps and structuredAttrs added
Date: Sat, 12 Dec 2026 13:37:57 +0000
Message-ID: <601352.patch.f530b1ef9fa1@nixpkgs.nixlore.dev>
In-Reply-To: <601352@nixpkgs.nixlore.dev>
References: <601352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601352/commits/f530b1ef9fa1659a7f3baff2e44ea07ae6476e6d
X-GitHub-Login: imizgun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ha/hammer-editor/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ha/hammer-editor/package.nix b/pkgs/by-name/ha/hammer-editor/package.nix
index c651ab27615e..8e06520cf326 100644
--- a/pkgs/by-name/ha/hammer-editor/package.nix
+++ b/pkgs/by-name/ha/hammer-editor/package.nix
@@ -52,6 +52,9 @@ stdenv.mkDerivation (finalAttrs: {
 
   sourceRoot = "hammer";
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
   nativeBuildInputs = [
     autoPatchelfHook
     makeWrapper
