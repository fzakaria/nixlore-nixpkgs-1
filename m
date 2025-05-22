From: "Jost Alemann" <alemann@posteo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] leo-editor: update meta.homepage
Date: Thu, 22 May 2025 14:23:25 +0000
Message-ID: <409785.patch.05f3285aae62@nixpkgs.nixlore.dev>
In-Reply-To: <409785@nixpkgs.nixlore.dev>
References: <409785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409785/commits/05f3285aae626fc54d708fe153ae458e02c153bb
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

meta.homepage seems outdated

(cherry picked from commit e6ee64c4d4657e625c8e2246d50155ba1b0f9ec9)
---
 pkgs/applications/editors/leo-editor/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/leo-editor/default.nix b/pkgs/applications/editors/leo-editor/default.nix
index b4d32534e284..2672900910ad 100644
--- a/pkgs/applications/editors/leo-editor/default.nix
+++ b/pkgs/applications/editors/leo-editor/default.nix
@@ -99,7 +99,7 @@ mkDerivation rec {
   '';
 
   meta = with lib; {
-    homepage = "http://leoeditor.com";
+    homepage = "https://leo-editor.github.io/leo-editor/";
     description = "A powerful folding editor";
     longDescription = "Leo is a PIM, IDE and outliner that accelerates the work flow of programmers, authors and web designers.";
     license = licenses.mit;
