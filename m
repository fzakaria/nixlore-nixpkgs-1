From: "vandy135" <110067885+vandy135@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] claude-code: 0.2.122 -> 1.0.1
Date: Sat, 24 May 2025 14:37:49 +0000
Message-ID: <410548.patch.e8a4b39efb0e@nixpkgs.nixlore.dev>
In-Reply-To: <410548@nixpkgs.nixlore.dev>
References: <410548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410548/commits/e8a4b39efb0e1d4a68504689f0f2ad9ea5726856
X-GitHub-Login: vandy135
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/claude-code/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cl/claude-code/package.nix b/pkgs/by-name/cl/claude-code/package.nix
index c395e785c544..7b637926922e 100644
--- a/pkgs/by-name/cl/claude-code/package.nix
+++ b/pkgs/by-name/cl/claude-code/package.nix
@@ -7,16 +7,16 @@
 
 buildNpmPackage rec {
   pname = "claude-code";
-  version = "0.2.122";
+  version = "1.0.1";
 
   nodejs = nodejs_20; # required for sandboxed Nix builds on Darwin
 
   src = fetchzip {
     url = "https://registry.npmjs.org/@anthropic-ai/claude-code/-/claude-code-${version}.tgz";
-    hash = "sha256-9w1wjuOTSphEfgKfNJhDFiTKuIJqfV6Bz4XEYXMIaGE=";
+    hash = "sha256-yZToTSbm+SdTaluLkEFaErnJ0I0sUVINgm/2cJAIp7I=";
   };
 
-  npmDepsHash = "sha256-71YPsgeI8bmb+wwFHS5XOXKJXsagWZj+hBf2T/+GYMU=";
+  npmDepsHash = "sha256-AaG2gFMCISndde0BP2ytwn8jtMkdMke7da39qN7yOYk=";
 
   postPatch = ''
     cp ${./package-lock.json} package-lock.json
