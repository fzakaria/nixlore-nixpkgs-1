From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 039/100] python312Packages.mypy-boto3-grafana: 1.36.0 -> 1.37.0
Date: Wed, 26 Feb 2025 16:35:26 +0000
Message-ID: <385292.patch.a75426a25d93@nixpkgs.nixlore.dev>
In-Reply-To: <385292@nixpkgs.nixlore.dev>
References: <385292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385292/commits/a75426a25d933de588bc1bb0a3f7d48e0adc041b
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index bfdfc8811cb7..f67ce9c5c83e 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -578,8 +578,8 @@ rec {
       "sha256-Xi0qA0cq98YeOAoJCGuXUk5cIEAkkhOR3KDaQD7qbic=";
 
   mypy-boto3-grafana =
-    buildMypyBoto3Package "grafana" "1.36.0"
-      "sha256-VyDTj6Ja+BY575tibQ/pKvvu64Hziux9cSnWG/kxmGA=";
+    buildMypyBoto3Package "grafana" "1.37.0"
+      "sha256-KE/Dg7NPJ+bXLCMypEpgcVrsBnp8HebDVmu39f/30QQ=";
 
   mypy-boto3-greengrass =
     buildMypyBoto3Package "greengrass" "1.36.0"
