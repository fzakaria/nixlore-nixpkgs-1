From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] strip-tags: 0.5.1 -> 0.6
Date: Sun, 02 Mar 2025 04:49:54 +0000
Message-ID: <386312.patch.90912f41701c@nixpkgs.nixlore.dev>
In-Reply-To: <386312@nixpkgs.nixlore.dev>
References: <386312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386312/commits/90912f41701c55c7b0588f47c4b287aa207fe0c6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/strip-tags/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/st/strip-tags/package.nix b/pkgs/by-name/st/strip-tags/package.nix
index 112e69f5f5fa..52d90e41e1e3 100644
--- a/pkgs/by-name/st/strip-tags/package.nix
+++ b/pkgs/by-name/st/strip-tags/package.nix
@@ -7,14 +7,14 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "strip-tags";
-  version = "0.5.1";
+  version = "0.6";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "simonw";
     repo = "strip-tags";
     tag = version;
-    hash = "sha256-Oy4xii668Y37gWJlXtF0LgU+r5seZX6l2SjlqLKzaSU=";
+    hash = "sha256-K+rImwURcN6UWjmFt7Y3YLC5s07zPAT5Xqd0k+3J9/s=";
   };
 
   build-system = with python3Packages; [
@@ -37,7 +37,7 @@ python3Packages.buildPythonApplication rec {
   meta = {
     description = "CLI tool for stripping tags from HTML";
     homepage = "https://github.com/simonw/strip-tags";
-    changelog = "https://github.com/simonw/strip-tags/releases/tag/${version}";
+    changelog = "https://github.com/simonw/strip-tags/releases/tag/${src.tag}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ erethon ];
     mainProgram = "strip-tags";
