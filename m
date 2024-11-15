From: "bpatel347" <bpatel347@gatech.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gitlab-runner: 17.2.0 -> 17.5.3
Date: Fri, 15 Nov 2024 00:15:45 +0000
Message-ID: <356040.patch.e79a0ea6552b@nixpkgs.nixlore.dev>
In-Reply-To: <356040@nixpkgs.nixlore.dev>
References: <356040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356040/commits/e79a0ea6552b2fe20463ecbb74bce9b1dfe53efb
X-GitHub-Login: bkp5190
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/gitlab-runner/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gi/gitlab-runner/package.nix b/pkgs/by-name/gi/gitlab-runner/package.nix
index 61d2af6ac7c8..a199defd6b28 100644
--- a/pkgs/by-name/gi/gitlab-runner/package.nix
+++ b/pkgs/by-name/gi/gitlab-runner/package.nix
@@ -1,7 +1,7 @@
 { lib, buildGoModule, fetchFromGitLab, bash }:
 
 let
-  version = "17.2.0";
+  version = "17.5.3";
 in
 buildGoModule rec {
   inherit version;
@@ -17,13 +17,13 @@ buildGoModule rec {
   # For patchShebangs
   buildInputs = [ bash ];
 
-  vendorHash = "sha256-1MwHss76apA9KoFhEU6lYiUACrPMGYzjhds6nTyNuJI=";
+  vendorHash = "sha256-VYvARhDAev137rZoVH9GEFvDwfuxuiuN7ffYELcRHdE=";
 
   src = fetchFromGitLab {
     owner = "gitlab-org";
     repo = "gitlab-runner";
     rev = "v${version}";
-    hash = "sha256-a2Igy4DS3fYTvPW1vvDrH/DjMQ4lG9cm/P3mFr+y9s4=";
+    hash = "sha256-kyjvc5Q7t3QiDyvZ1RnHJUGdDn9lykXEzqwJJmJP3TY=";
   };
 
   patches = [
