From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xonsh-unwrapped: 0.14.0 -> 0.14.4
Date: Sat, 20 Jan 2024 12:07:34 +0000
Message-ID: <282316.patch.784aeb6f3305@nixpkgs.nixlore.dev>
In-Reply-To: <282316@nixpkgs.nixlore.dev>
References: <282316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282316/commits/784aeb6f33050879b70492061e760285f34d6257
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/shells/xonsh/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/shells/xonsh/default.nix b/pkgs/shells/xonsh/default.nix
index 67896d83632d..822167bc9f6c 100644
--- a/pkgs/shells/xonsh/default.nix
+++ b/pkgs/shells/xonsh/default.nix
@@ -8,7 +8,7 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "xonsh";
-  version = "0.14.0";
+  version = "0.14.4";
   format = "pyproject";
 
   # fetch from github because the pypi package ships incomplete tests
@@ -16,7 +16,7 @@ python3.pkgs.buildPythonApplication rec {
     owner = "xonsh";
     repo = "xonsh";
     rev = "refs/tags/${version}";
-    hash = "sha256-ZrPKKa/vl06QAjGr16ZzKF/DAByFHr6ze2WVOCa+wf8=";
+    hash = "sha256-7qOEc4RSdOO059LietKnrxY7cy9MfgmfJjdqZZ5ENLU=";
   };
 
   env.LC_ALL = "en_US.UTF-8";
