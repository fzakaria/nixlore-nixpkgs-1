From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] modelscan: 0.8.4 -> 0.8.5
Date: Fri, 28 Mar 2025 11:44:35 +0000
Message-ID: <393987.patch.40bacb9d3f58@nixpkgs.nixlore.dev>
In-Reply-To: <393987@nixpkgs.nixlore.dev>
References: <393987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393987/commits/40bacb9d3f58574a95084517148397875eae27cc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/modelscan/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mo/modelscan/package.nix b/pkgs/by-name/mo/modelscan/package.nix
index cafca6d687e5..eb746ead7b83 100644
--- a/pkgs/by-name/mo/modelscan/package.nix
+++ b/pkgs/by-name/mo/modelscan/package.nix
@@ -6,14 +6,14 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "modelscan";
-  version = "0.8.4";
+  version = "0.8.5";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "protectai";
     repo = "modelscan";
     tag = "v${version}";
-    hash = "sha256-tpxonfkdqPNLQQPjn+uIYSEzpXfeoRk4PG14cXR+tS8=";
+    hash = "sha256-8VupkPiHebVtOqMdtkBflAI1zPRdDSvHCEq3ghjASaE=";
   };
 
   build-system = with python3.pkgs; [
@@ -49,7 +49,7 @@ python3.pkgs.buildPythonApplication rec {
   meta = with lib; {
     description = "Protection against Model Serialization Attacks";
     homepage = "https://github.com/protectai/modelscan";
-    changelog = "https://github.com/protectai/modelscan/releases/tag/v${version}";
+    changelog = "https://github.com/protectai/modelscan/releases/tag/${src.tag}";
     license = licenses.asl20;
     maintainers = with maintainers; [ fab ];
     mainProgram = "modelscan";
