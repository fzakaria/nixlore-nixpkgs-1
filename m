From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.glocaltokens: 0.7.3 -> 0.7.4
Date: Wed, 11 Jun 2025 09:35:43 +0000
Message-ID: <415801.patch.fafb03af9e43@nixpkgs.nixlore.dev>
In-Reply-To: <415801@nixpkgs.nixlore.dev>
References: <415801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415801/commits/fafb03af9e432a545e35cff22e03e3a01ca5538c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/glocaltokens/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/glocaltokens/default.nix b/pkgs/development/python-modules/glocaltokens/default.nix
index 35fd6808add1..03d919fe5d1d 100644
--- a/pkgs/development/python-modules/glocaltokens/default.nix
+++ b/pkgs/development/python-modules/glocaltokens/default.nix
@@ -22,14 +22,14 @@
 
 buildPythonPackage rec {
   pname = "glocaltokens";
-  version = "0.7.3";
+  version = "0.7.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "leikoilja";
     repo = "glocaltokens";
     tag = "v${version}";
-    hash = "sha256-wX0L9sNjPbd5lXtFs5B3DG3gtZKhlZG9bnnBKV32rSE=";
+    hash = "sha256-lUPx4HtR9n9hFwKljtCg3CYP7hl88TOLWmQ2XZL+ejY=";
   };
 
   build-system = [
@@ -60,7 +60,7 @@ buildPythonPackage rec {
   meta = {
     description = "Library to extract google home devices local authentication tokens from google servers";
     homepage = "https://github.com/leikoilja/glocaltokens";
-    changelog = "https://github.com/leikoilja/glocaltokens/releases/tag/v${version}";
+    changelog = "https://github.com/leikoilja/glocaltokens/releases/tag/${src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
       hensoko
