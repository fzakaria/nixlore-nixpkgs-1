From: "Valentin Gagarin" <valentin.gagarin@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] shorter repl example
Date: Wed, 05 Jun 2024 09:03:45 +0000
Message-ID: <317392.patch.e9b6bec5056c@nixpkgs.nixlore.dev>
In-Reply-To: <317392@nixpkgs.nixlore.dev>
References: <317392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317392/commits/e9b6bec5056ccc6673d83f77471f15bd8e02862a
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/languages-frameworks/index.md | 2 --
 1 file changed, 2 deletions(-)

diff --git a/doc/languages-frameworks/index.md b/doc/languages-frameworks/index.md
index 4d55f5c28e2b..62540b83dff1 100644
--- a/doc/languages-frameworks/index.md
+++ b/doc/languages-frameworks/index.md
@@ -18,8 +18,6 @@ Each supported language or software ecosystem has its own package set named `<la
 
   ```shell-session
   $ nix repl '<nixpkgs>' -I nixpkgs=channel:nixpkgs-unstable
-  nix-repl> javaP<tab>
-  nix-repl> javaPackages
   nix-repl> javaPackages.<tab>
   javaPackages.compiler               javaPackages.openjfx15              javaPackages.openjfx21              javaPackages.recurseForDerivations
   javaPackages.jogl_2_4_0             javaPackages.openjfx17              javaPackages.openjfx22
