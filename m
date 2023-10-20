From: "Mirko Lenz" <mirko@mirkolenz.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] poetryPlugins.poetry-plugin-up: 0.4.0 -> 0.7.0
Date: Fri, 20 Oct 2023 14:18:09 +0000
Message-ID: <262308.patch.e4e2245d352a@nixpkgs.nixlore.dev>
In-Reply-To: <262308@nixpkgs.nixlore.dev>
References: <262308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262308/commits/e4e2245d352af4c8f37b2975998fe06adf6f27e1
X-GitHub-Login: mirkolenz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/MousaZeidBaker/poetry-plugin-up/compare/refs/tags/0.4.0...0.7.0

Changelog: https://github.com/MousaZeidBaker/poetry-plugin-up/releases/tag/0.7.0
---
 .../package-management/poetry/plugins/poetry-plugin-up.nix    | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/package-management/poetry/plugins/poetry-plugin-up.nix b/pkgs/tools/package-management/poetry/plugins/poetry-plugin-up.nix
index b9ac5d4ada01..e737173a857e 100644
--- a/pkgs/tools/package-management/poetry/plugins/poetry-plugin-up.nix
+++ b/pkgs/tools/package-management/poetry/plugins/poetry-plugin-up.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "poetry-plugin-up";
-  version = "0.4.0";
+  version = "0.7.0";
   format = "pyproject";
 
   src = fetchFromGitHub {
     owner = "MousaZeidBaker";
     repo = pname;
     rev = "refs/tags/${version}";
-    hash = "sha256-ENw+6DdQkRLnAlIuIEdZzIsFP7ILqA9WatlVZYNJSxw=";
+    hash = "sha256-RjyRnCrHLKBJm8WMzQd0WcfpO8Ve+ydvUTN4EnVunlI=";
   };
 
   nativeBuildInputs = [
