From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] expr: update repository owner
Date: Thu, 05 Dec 2024 05:11:08 +0000
Message-ID: <361963.patch.c434c9198d11@nixpkgs.nixlore.dev>
In-Reply-To: <361963@nixpkgs.nixlore.dev>
References: <361963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361963/commits/c434c9198d11ab499921e99150f04dc996cdd726
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is clarified in https://github.com/expr-lang/expr/commit/4391851a621e2c1b7e9995fcb4f79337f2545b3e,
which was signed by the original author.
---
 pkgs/by-name/ex/expr/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ex/expr/package.nix b/pkgs/by-name/ex/expr/package.nix
index 33dce18738e9..3fa6182c6f88 100644
--- a/pkgs/by-name/ex/expr/package.nix
+++ b/pkgs/by-name/ex/expr/package.nix
@@ -8,7 +8,7 @@ buildGoModule rec {
   version = "1.16.9";
 
   src = fetchFromGitHub {
-    owner = "antonmedv";
+    owner = "expr-lang";
     repo = "expr";
     rev = "v${version}";
     hash = "sha256-AyFL+XHxitueAadx1M/xWqeittDCQ/hzsE/fUzt75yI=";
@@ -26,8 +26,8 @@ buildGoModule rec {
 
   meta = with lib; {
     description = "Expression language and expression evaluation for Go";
-    homepage = "https://github.com/antonmedv/expr";
-    changelog = "https://github.com/antonmedv/expr/releases/tag/${src.rev}";
+    homepage = "https://github.com/expr-lang/expr";
+    changelog = "https://github.com/expr-lang/expr/releases/tag/${src.rev}";
     license = licenses.mit;
     maintainers = with maintainers; [ figsoda ];
     mainProgram = "expr";
