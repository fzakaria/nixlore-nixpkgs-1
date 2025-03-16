From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mud: 1.0.11 -> 1.0.12
Date: Sun, 16 Mar 2025 18:09:11 +0000
Message-ID: <390446.patch.e0943517f6a0@nixpkgs.nixlore.dev>
In-Reply-To: <390446@nixpkgs.nixlore.dev>
References: <390446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390446/commits/e0943517f6a059f2db48dd47e432055c7b80a572
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mu/mud/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mu/mud/package.nix b/pkgs/by-name/mu/mud/package.nix
index a8109b0208df..b67867c11517 100644
--- a/pkgs/by-name/mu/mud/package.nix
+++ b/pkgs/by-name/mu/mud/package.nix
@@ -6,14 +6,14 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "mud";
-  version = "1.0.11";
+  version = "1.0.12";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "jasursadikov";
     repo = "mud";
     tag = "v${version}";
-    hash = "sha256-HnYBHfburJuA/yRV4Nb8HApi7kfkONh5N9t221GOxMw=";
+    hash = "sha256-fFSnkodYhV1dokCJq43PwXxjIeAkObYZA3VxhjGZlhM=";
   };
 
   build-system = with python3Packages; [
@@ -35,7 +35,7 @@ python3Packages.buildPythonApplication rec {
     description = "multi-directory git runner which allows you to run git commands in a multiple repositories";
     homepage = "https://github.com/jasursadikov/mud";
     license = lib.licenses.mit;
-    changelog = "https://github.com/jasursadikov/mud/releases/tag/v${version}";
+    changelog = "https://github.com/jasursadikov/mud/releases/tag/${src.tag}";
     maintainers = with lib.maintainers; [ genga898 ];
     mainProgram = "mud";
   };
