From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.experiment-utilities: 0.3.8 -> 0.3.9
Date: Sun, 02 Feb 2025 13:33:00 +0000
Message-ID: <378821.patch.9c9121755402@nixpkgs.nixlore.dev>
In-Reply-To: <378821@nixpkgs.nixlore.dev>
References: <378821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378821/commits/9c9121755402bf478475e0ac911b24ef8a93df6c
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/ChrisReinke/exputils/compare/refs/tags/v0.3.8...v0.3.9

Changelog: https://github.com/ChrisReinke/exputils/releases/tag/v0.3.9
---
 .../python-modules/experiment-utilities/default.nix           | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/experiment-utilities/default.nix b/pkgs/development/python-modules/experiment-utilities/default.nix
index 983f259c10c6..08c72cb88c3e 100644
--- a/pkgs/development/python-modules/experiment-utilities/default.nix
+++ b/pkgs/development/python-modules/experiment-utilities/default.nix
@@ -27,14 +27,14 @@
 
 buildPythonPackage rec {
   pname = "experiment-utilities";
-  version = "0.3.8";
+  version = "0.3.9";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ChrisReinke";
     repo = "exputils";
     tag = "v${version}";
-    hash = "sha256-fo8kwxm5/oEuLXVKhBrvKg18S0Yh6SkkNRaHUGJfdw4=";
+    hash = "sha256-LQ1RjDcOL1SroNzWSfSS2OUSqsGgWOly7bLcbZ7e8LY=";
   };
 
   pythonRelaxDeps = [
