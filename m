From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.diagrams: 0.24.2 -> 0.24.4
Date: Thu, 08 May 2025 07:00:32 +0000
Message-ID: <405143.patch.0b91cf8e46af@nixpkgs.nixlore.dev>
In-Reply-To: <405143@nixpkgs.nixlore.dev>
References: <405143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405143/commits/0b91cf8e46afbaeae55dc91b0d7e51dd5e99dd1b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/diagrams/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/diagrams/default.nix b/pkgs/development/python-modules/diagrams/default.nix
index 0656a8de12a5..96fefb8ae8bb 100644
--- a/pkgs/development/python-modules/diagrams/default.nix
+++ b/pkgs/development/python-modules/diagrams/default.nix
@@ -15,7 +15,7 @@
 
 buildPythonPackage rec {
   pname = "diagrams";
-  version = "0.24.2";
+  version = "0.24.4";
   pyproject = true;
 
   disabled = pythonOlder "3.9";
@@ -24,7 +24,7 @@ buildPythonPackage rec {
     owner = "mingrammer";
     repo = "diagrams";
     tag = "v${version}";
-    hash = "sha256-xdc8qHvLKy5QV/1c87o7H/VhitUhpH/+VgqBHn2a8lg=";
+    hash = "sha256-N4JGrtgLgGUayFR6/xTf3GZEZjtxC/4De3ZCfRZbi6M=";
   };
 
   patches = [
@@ -66,7 +66,7 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "Diagram as Code";
     homepage = "https://diagrams.mingrammer.com/";
-    changelog = "https://github.com/mingrammer/diagrams/releases/tag/v${version}";
+    changelog = "https://github.com/mingrammer/diagrams/releases/tag/${src.tag}";
     license = licenses.mit;
     maintainers = with maintainers; [ addict3d ];
   };
