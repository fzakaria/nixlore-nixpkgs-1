From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.glocaltokens: 0.7.4 -> 0.7.5
Date: Sat, 21 Jun 2025 19:48:57 +0000
Message-ID: <418828.patch.0c9e4ca4c817@nixpkgs.nixlore.dev>
In-Reply-To: <418828@nixpkgs.nixlore.dev>
References: <418828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418828/commits/0c9e4ca4c817936166b1eb4b195b2455f042b306
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/leikoilja/glocaltokens/compare/refs/tags/v0.7.4...refs/tags/v0.7.5

Changelog: https://github.com/leikoilja/glocaltokens/releases/tag/v0.7.5
---
 pkgs/development/python-modules/glocaltokens/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/glocaltokens/default.nix b/pkgs/development/python-modules/glocaltokens/default.nix
index 03d919fe5d1d..42f0d66968a1 100644
--- a/pkgs/development/python-modules/glocaltokens/default.nix
+++ b/pkgs/development/python-modules/glocaltokens/default.nix
@@ -22,14 +22,14 @@
 
 buildPythonPackage rec {
   pname = "glocaltokens";
-  version = "0.7.4";
+  version = "0.7.5";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "leikoilja";
     repo = "glocaltokens";
     tag = "v${version}";
-    hash = "sha256-lUPx4HtR9n9hFwKljtCg3CYP7hl88TOLWmQ2XZL+ejY=";
+    hash = "sha256-anIiYNUVHHzv21yV7Y3S+lIst3iWEwgQZD9Ymx86tbk=";
   };
 
   build-system = [
