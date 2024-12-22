From: "darwincereska" <157426553+darwincereska@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/11] Update package.nix
Date: Sun, 22 Dec 2024 00:44:43 +0000
Message-ID: <367252.patch.276711205a01@nixpkgs.nixlore.dev>
In-Reply-To: <367252@nixpkgs.nixlore.dev>
References: <367252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367252/commits/276711205a01621d9d2d8ec012682ad7d33505a4
X-GitHub-Login: darwincereska
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ah/ahoy/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ah/ahoy/package.nix b/pkgs/by-name/ah/ahoy/package.nix
index 0514417a8396..d38412d634bc 100644
--- a/pkgs/by-name/ah/ahoy/package.nix
+++ b/pkgs/by-name/ah/ahoy/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   fetchFromGitHub,
-  buildGoModule
+  buildGoModule,
 }:
 buildGoModule rec {
   pname = "ahoy";
@@ -14,7 +14,9 @@ buildGoModule rec {
   };
   vendorHash = null;
   outputs = [ "out" ];
-  ldflags = ["-s -w -X main.version=${version} -X main.GitCommit= -X main.GitBranch= -X main.BuildTime="];
+  ldflags = [
+    "-s -w -X main.version=${version} -X main.GitCommit= -X main.GitBranch= -X main.BuildTime="
+  ];
   meta = {
     description = "Create self-documenting cli programs from YAML files. Easily wrap bash, grunt, npm, docker, (anything) to standardize your processes and make the lives of the people working on your project better.";
     homepage = "https://github.com/ahoy-cli/ahoy";
