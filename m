From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] emacsPackages.consult-gh: 20230706.438 -> 0.12-unstable-2024-04-23
Date: Thu, 11 Jul 2024 01:55:35 +0000
Message-ID: <326235.patch.39027cc45965@nixpkgs.nixlore.dev>
In-Reply-To: <326235@nixpkgs.nixlore.dev>
References: <326235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326235/commits/39027cc4596595f53eba5a1bfc8d10657b0fe769
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../elisp-packages/manual-packages/consult-gh/default.nix   | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/consult-gh/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/consult-gh/default.nix
index e6e53f96f659..63f0c9a07f01 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/consult-gh/default.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/consult-gh/default.nix
@@ -11,11 +11,11 @@
 }:
 
 let
-  commit = "1fe876d9552b6ec6af257a4299a34eca99b40539";
+  commit = "3a07139a1f7e38b959ce177a122c8f47c401d7fa";
 in
 melpaBuild {
   pname = "consult-gh";
-  version = "20230706.438";
+  version = "0.12-unstable-2024-04-23";
 
   inherit commit;
 
@@ -23,7 +23,7 @@ melpaBuild {
     owner = "armindarvish";
     repo = "consult-gh";
     rev = commit;
-    hash = "sha256-bi+qlNvNMXbS4cXbXt01txwD2NAyAqJGNKeOtdtj7tg=";
+    hash = "sha256-BZloG5RuQzC2RwCfvqPPhGcbsCabQWBnRHdU62rwNdo=";
   };
 
   packageRequires = [
