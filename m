From: "Tom Cassady" <heytcass@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] claude-code: 0.2.30 -> 0.2.35
Date: Sat, 08 Mar 2025 03:45:18 +0000
Message-ID: <388122.patch.741627a861ff@nixpkgs.nixlore.dev>
In-Reply-To: <388122@nixpkgs.nixlore.dev>
References: <388122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388122/commits/741627a861ffc80fc41983b7ab4e40aee7c38f6f
X-GitHub-Login: heytcass
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated version to 0.2.35.
Updated fetchzip hash and npmDepsHash.
---
 pkgs/by-name/cl/claude-code/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cl/claude-code/package.nix b/pkgs/by-name/cl/claude-code/package.nix
index ad3d7129b370..e26ddfd528cc 100644
--- a/pkgs/by-name/cl/claude-code/package.nix
+++ b/pkgs/by-name/cl/claude-code/package.nix
@@ -6,14 +6,14 @@
 
 buildNpmPackage rec {
   pname = "claude-code";
-  version = "0.2.30";
+  version = "0.2.35";
 
   src = fetchzip {
     url = "https://registry.npmjs.org/@anthropic-ai/claude-code/-/claude-code-${version}.tgz";
-    hash = "sha256-i8C4lYryWUoLWLGryrte10nmKFbHLHJpoVD0z0CbdPo=";
+    hash = "sha256-snlG8d+yDNmeGtq3Zbjr2cXdfGlRt6F8xSAou9uN9Cc=";
   };
 
-  npmDepsHash = "sha256-p8ghlzCQ++gsVNmm3BliG3Q8VBu/PqJalBUJwP7GiyU=";
+  npmDepsHash = "sha256-snlG8d+yDNmeGtq3Zbjr2cXdfGlRt6F8xSAou9uN9Cc=";
 
   postPatch = ''
     cp ${./package-lock.json} package-lock.json
