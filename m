From: "Kyle Carberry" <kyle@carberry.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] coder: add kylecarbs as maintainer
Date: Tue, 30 Apr 2024 01:01:16 +0000
Message-ID: <307867.patch.88cf7ffb5dfa@nixpkgs.nixlore.dev>
In-Reply-To: <307867@nixpkgs.nixlore.dev>
References: <307867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307867/commits/88cf7ffb5dfa67201bbd9808375eab3d91d33194
X-GitHub-Login: kylecarbs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/coder/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/coder/default.nix b/pkgs/development/tools/coder/default.nix
index 32652e5a5681..d2b1d1c52a63 100644
--- a/pkgs/development/tools/coder/default.nix
+++ b/pkgs/development/tools/coder/default.nix
@@ -100,7 +100,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     homepage = "https://coder.com";
     license = lib.licenses.agpl3Only;
     mainProgram = "coder";
-    maintainers = with lib.maintainers; [ ghuntley urandom ];
+    maintainers = with lib.maintainers; [ ghuntley kylecarbs urandom ];
   };
 
   passthru = {
