From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fedifetcher: 7.0.5 -> 7.1.1
Date: Wed, 26 Jun 2024 22:37:13 +0000
Message-ID: <322764.patch.1b9d6db569c8@nixpkgs.nixlore.dev>
In-Reply-To: <322764@nixpkgs.nixlore.dev>
References: <322764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322764/commits/1b9d6db569c8831721ff3a6676107836c49e3200
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/nanos/FediFetcher/releases/tag/v7.1.1
Changelog: https://github.com/nanos/FediFetcher/releases/tag/v7.1.0
Changelog: https://github.com/nanos/FediFetcher/releases/tag/v7.0.8
Changelog: https://github.com/nanos/FediFetcher/releases/tag/v7.0.7
Changelog: https://github.com/nanos/FediFetcher/releases/tag/v7.0.6
---
 pkgs/tools/misc/fedifetcher/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/misc/fedifetcher/default.nix b/pkgs/tools/misc/fedifetcher/default.nix
index a276c8029084..1210b7146fdb 100644
--- a/pkgs/tools/misc/fedifetcher/default.nix
+++ b/pkgs/tools/misc/fedifetcher/default.nix
@@ -2,14 +2,14 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "fedifetcher";
-  version = "7.0.5";
+  version = "7.1.1";
   format = "other";
 
   src = fetchFromGitHub {
     owner = "nanos";
     repo = "FediFetcher";
     rev = "refs/tags/v${version}";
-    hash = "sha256-60TYgvAvdNI9vVK9gy4n2aYukWCp3UP+8FTywKb07bI=";
+    hash = "sha256-HMpLn73PTk3kwlNof4EZhRHRlHUEfzJt5raYaEqWrjI=";
   };
 
   propagatedBuildInputs = with python3.pkgs; [
