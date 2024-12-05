From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] fable: 4.20.0 -> 4.24.0
Date: Thu, 05 Dec 2024 13:54:51 +0000
Message-ID: <362087.patch.1ac8583a7a88@nixpkgs.nixlore.dev>
In-Reply-To: <362087@nixpkgs.nixlore.dev>
References: <362087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362087/commits/1ac8583a7a88e84b9099f52362b559569ecbfec2
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit fb426e653dda5e30de0ae656a9ff817e2ba9efa4)
---
 pkgs/development/tools/fable/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/fable/default.nix b/pkgs/development/tools/fable/default.nix
index 5ea966199cdb..31013115cb09 100644
--- a/pkgs/development/tools/fable/default.nix
+++ b/pkgs/development/tools/fable/default.nix
@@ -6,9 +6,9 @@
 
 buildDotnetGlobalTool (finalAttrs: {
   pname = "fable";
-  version = "4.20.0";
+  version = "4.24.0";
 
-  nugetHash = "sha256-K3908gEbl9crT4wmZfBtvag5Z6qYABfalBfLZlqZuDk=";
+  nugetHash = "sha256-ERewWqfEyyZKpHFFALpMGJT0fDWywBYY5buU/wTZZTg=";
 
   passthru.tests = testers.testVersion {
     package = finalAttrs.finalPackage;
