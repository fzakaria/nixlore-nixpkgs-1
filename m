From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] trueseeing: 2.1.7 -> 2.1.9
Date: Mon, 01 Jan 2024 10:42:26 +0000
Message-ID: <278045.patch.4b0b110a0905@nixpkgs.nixlore.dev>
In-Reply-To: <278045@nixpkgs.nixlore.dev>
References: <278045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278045/commits/4b0b110a090532b6dceb7292dfcb4804cd4c8563
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/alterakey/trueseeing/compare/refs/tags/v2.1.7...v2.1.9

Changelog: https://github.com/alterakey/trueseeing/releases/tag/v2.1.9
---
 pkgs/tools/security/trueseeing/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/security/trueseeing/default.nix b/pkgs/tools/security/trueseeing/default.nix
index a9c4f300141f..ad9fd643a355 100644
--- a/pkgs/tools/security/trueseeing/default.nix
+++ b/pkgs/tools/security/trueseeing/default.nix
@@ -5,14 +5,14 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "trueseeing";
-  version = "2.1.7";
+  version = "2.1.9";
   format = "pyproject";
 
   src = fetchFromGitHub {
     owner = "alterakey";
     repo = pname;
     rev = "refs/tags/v${version}";
-    hash = "sha256-pnIn+Rqun5J3F9cgeBUBX4e9WP5fgbm+vwN3Wqh/yEc=";
+    hash = "sha256-g5OqdnPtGGV4wBwPRAjH3lweguwlfVcgpNLlq54OHKA=";
   };
 
   nativeBuildInputs = with python3.pkgs; [
