From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] valeStyles.proselint: 0.3.3 -> 0.3.4
Date: Mon, 10 Jun 2024 05:15:49 +0000
Message-ID: <318692.patch.a0a3f529b3a0@nixpkgs.nixlore.dev>
In-Reply-To: <318692@nixpkgs.nixlore.dev>
References: <318692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318692/commits/a0a3f529b3a0640f2dd060010c1fe6fb7b0cc1e9
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 465025e57674363fb9b2699f39bc88a54f0b4da6)
---
 pkgs/tools/text/vale/styles.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/text/vale/styles.nix b/pkgs/tools/text/vale/styles.nix
index 54764f77ff47..facf8493a11a 100644
--- a/pkgs/tools/text/vale/styles.nix
+++ b/pkgs/tools/text/vale/styles.nix
@@ -96,12 +96,12 @@ in
 
   proselint = buildStyle rec {
     name = "proselint";
-    version = "0.3.3";
+    version = "0.3.4";
     src = fetchFromGitHub {
       owner = "errata-ai";
       repo = "proselint";
       rev = "v${version}";
-      hash = "sha256-faeWr1bRhnKsycJY89WqnRv8qIowUmz3EQvDyjtl63w=";
+      hash = "sha256-ryKJDX1JrvDWVKLC5qQGctweDf74yuwEXxl/IqumM4s=";
     };
     meta = {
       description = "A Vale-compatible implementation of Python's proselint linter";
