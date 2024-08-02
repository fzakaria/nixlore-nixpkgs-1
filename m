From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] timetagger_cli: 23.8.3 -> 24.7.1
Date: Fri, 02 Aug 2024 20:25:25 +0000
Message-ID: <331846.patch.0c69b24df08f@nixpkgs.nixlore.dev>
In-Reply-To: <331846@nixpkgs.nixlore.dev>
References: <331846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331846/commits/0c69b24df08f3e6a13a2679e8209207028bee0ab
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/timetagger_cli/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/misc/timetagger_cli/default.nix b/pkgs/tools/misc/timetagger_cli/default.nix
index cea0a53c79de..576b0b55e57c 100644
--- a/pkgs/tools/misc/timetagger_cli/default.nix
+++ b/pkgs/tools/misc/timetagger_cli/default.nix
@@ -5,14 +5,14 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "timetagger_cli";
-  version = "23.8.3";
+  version = "24.7.1";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "almarklein";
     repo = "timetagger_cli";
     rev = "refs/tags/v${version}";
-    hash = "sha256-vOpwMR7/EGf/l5KvlHn7mQ1vGGZ1Whd5x2uxLV9nCbk=";
+    hash = "sha256-PEuSFDkBqDegZD0Nh8jRJ/zm/6vT2lq7/llbXBvojkc=";
   };
 
   propagatedBuildInputs = with python3.pkgs; [
