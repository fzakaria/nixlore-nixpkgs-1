From: "Dionysis Grigoropoulos" <dgrig@erethon.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] files-to-prompt: 0.4 -> 0.5
Date: Mon, 17 Feb 2025 09:43:28 +0000
Message-ID: <382789.patch.cf9e1c988ab0@nixpkgs.nixlore.dev>
In-Reply-To: <382789@nixpkgs.nixlore.dev>
References: <382789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382789/commits/cf9e1c988ab08795cbbe9de40c601e79449bc979
X-GitHub-Login: Erethon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/simonw/files-to-prompt/compare/0.4...0.5

Changelog: https://github.com/simonw/files-to-prompt/releases/tag/0.5
---
 pkgs/by-name/fi/files-to-prompt/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fi/files-to-prompt/package.nix b/pkgs/by-name/fi/files-to-prompt/package.nix
index efe36136e2d8..94575de68344 100644
--- a/pkgs/by-name/fi/files-to-prompt/package.nix
+++ b/pkgs/by-name/fi/files-to-prompt/package.nix
@@ -7,14 +7,14 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "files-to-prompt";
-  version = "0.4";
+  version = "0.5";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "simonw";
     repo = "files-to-prompt";
     tag = version;
-    hash = "sha256-gl3j0ok/hlFfIF3HhhzYrUZuNlAtU7y+Ej29sQv9tP4=";
+    hash = "sha256-nO4I9qgG83OnWw6/FWSqx0Du5d3s5dLBjtMQLstWPEY";
   };
 
   build-system = with python3Packages; [
