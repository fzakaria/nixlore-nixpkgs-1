From: "bpatel347" <bpatel347@gatech.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gitlab-runner: 17.5.3 -> 17.6.0
Date: Fri, 15 Nov 2024 00:15:46 +0000
Message-ID: <356040.patch.9e2f2f48ea39@nixpkgs.nixlore.dev>
In-Reply-To: <356040@nixpkgs.nixlore.dev>
References: <356040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356040/commits/9e2f2f48ea39fcdb908bcbc5cd9994591f34bd70
X-GitHub-Login: bkp5190
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/gitlab-runner/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gi/gitlab-runner/package.nix b/pkgs/by-name/gi/gitlab-runner/package.nix
index a199defd6b28..04f994a7923f 100644
--- a/pkgs/by-name/gi/gitlab-runner/package.nix
+++ b/pkgs/by-name/gi/gitlab-runner/package.nix
@@ -1,7 +1,7 @@
 { lib, buildGoModule, fetchFromGitLab, bash }:
 
 let
-  version = "17.5.3";
+  version = "17.6.0";
 in
 buildGoModule rec {
   inherit version;
@@ -17,13 +17,13 @@ buildGoModule rec {
   # For patchShebangs
   buildInputs = [ bash ];
 
-  vendorHash = "sha256-VYvARhDAev137rZoVH9GEFvDwfuxuiuN7ffYELcRHdE=";
+  vendorHash = "sha256-NWZITYOFpvlhLkRwXGJIWmFJ1hDjaxYuIk/8mGTcsQs=";
 
   src = fetchFromGitLab {
     owner = "gitlab-org";
     repo = "gitlab-runner";
     rev = "v${version}";
-    hash = "sha256-kyjvc5Q7t3QiDyvZ1RnHJUGdDn9lykXEzqwJJmJP3TY=";
+    hash = "sha256-p/4RD/cSGPG1vH3Ez8o51llm4KdJ9wqEhYBic7fhEe4=";
   };
 
   patches = [
