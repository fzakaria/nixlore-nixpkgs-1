From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] pywal16: 3.7.1 -> 3.7.2
Date: Thu, 28 Nov 2024 06:18:52 +0000
Message-ID: <359741.patch.e2317b109f26@nixpkgs.nixlore.dev>
In-Reply-To: <359741@nixpkgs.nixlore.dev>
References: <359741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359741/commits/e2317b109f26f822bd92dccc251f64100b27e87f
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/eylles/pywal16/compare/refs/tags/3.7.1...3.7.2

Changelog: https://github.com/eylles/pywal16/blob/refs/tags/3.7.2/CHANGELOG.md
---
 pkgs/by-name/py/pywal16/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/py/pywal16/package.nix b/pkgs/by-name/py/pywal16/package.nix
index ec8c8e100e77..0c6a226e806d 100644
--- a/pkgs/by-name/py/pywal16/package.nix
+++ b/pkgs/by-name/py/pywal16/package.nix
@@ -9,14 +9,14 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "pywal16";
-  version = "3.7.1";
+  version = "3.7.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "eylles";
     repo = "pywal16";
-    rev = "refs/tags/${version}";
-    hash = "sha256-XDOmpeONPW6b1ZEGk272wwraTLR8PjjniIXm0M9BGU4=";
+    tag = version;
+    hash = "sha256-aizuON8Y321i7bF2SuC5UC1iOWHY217ccfzY9WmaevQ=";
   };
 
   build-system = [ python3.pkgs.setuptools ];
@@ -56,7 +56,7 @@ python3.pkgs.buildPythonApplication rec {
   meta = {
     description = "16 colors fork of pywal";
     homepage = "https://github.com/eylles/pywal16";
-    changelog = "https://github.com/eylles/pywal16/blob/${src.rev}/CHANGELOG.md";
+    changelog = "https://github.com/eylles/pywal16/blob/refs/tags/${version}/CHANGELOG.md";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ moraxyc ];
     mainProgram = "wal";
