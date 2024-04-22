From: "Julien Goux" <hi@jgoux.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] infisical: remove jgoux from maintainers
Date: Mon, 22 Apr 2024 07:05:53 +0000
Message-ID: <305931.patch.a9054ee8f6a4@nixpkgs.nixlore.dev>
In-Reply-To: <305931@nixpkgs.nixlore.dev>
References: <305931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305931/commits/a9054ee8f6a42dd672c3031c59394ece30e19a34
X-GitHub-Login: jgoux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix              | 6 ------
 pkgs/development/tools/infisical/default.nix | 2 +-
 2 files changed, 1 insertion(+), 7 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index faa621e90559..a54d1c54a198 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -9385,12 +9385,6 @@
     githubId = 6445082;
     name = "Joseph Lukasik";
   };
-  jgoux = {
-    email = "hi@jgoux.dev";
-    github = "jgoux";
-    githubId = 1443499;
-    name = "Julien Goux";
-  };
   jhh = {
     email = "jeff@j3ff.io";
     github = "jhh";
diff --git a/pkgs/development/tools/infisical/default.nix b/pkgs/development/tools/infisical/default.nix
index 849144616f92..cf7efdca7849 100644
--- a/pkgs/development/tools/infisical/default.nix
+++ b/pkgs/development/tools/infisical/default.nix
@@ -76,7 +76,7 @@ stdenv.mkDerivation {
     changelog = "https://github.com/infisical/infisical/releases/tag/infisical-cli%2Fv${version}";
     license = licenses.mit;
     mainProgram = "infisical";
-    maintainers = [ maintainers.ivanmoreau maintainers.jgoux ];
+    maintainers = [ maintainers.ivanmoreau ];
     platforms = [
       "x86_64-linux"
       "aarch64-linux"
