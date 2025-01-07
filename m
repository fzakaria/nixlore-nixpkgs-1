From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 007/100] python312Packages.mypy-boto3-ecr: 1.35.90 -> 1.35.93
Date: Tue, 07 Jan 2025 08:44:06 +0000
Message-ID: <371726.patch.f02b51a2ab82@nixpkgs.nixlore.dev>
In-Reply-To: <371726@nixpkgs.nixlore.dev>
References: <371726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371726/commits/f02b51a2ab82e66ab54fce10944794417109d2ec
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 76e3f4fd1f29..5328ae1d6420 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -454,8 +454,8 @@ rec {
       "sha256-vdlq5ewSsDr0q4bjA3DlJsmT4GQANhWqu3HEJapOQJs=";
 
   mypy-boto3-ecr =
-    buildMypyBoto3Package "ecr" "1.35.90"
-      "sha256-ocIOtpU5Ae9ggyXOTWY5LnpfGUnDHdG1e1XuO5q833w=";
+    buildMypyBoto3Package "ecr" "1.35.93"
+      "sha256-VylacqlHO4VCV4qxXrCkkJytbyzuHaQc5qikCrcFFDg=";
 
   mypy-boto3-ecr-public =
     buildMypyBoto3Package "ecr-public" "1.35.90"
