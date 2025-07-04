From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 073/100] python312Packages.mypy-boto3-kafkaconnect: 1.38.0 -> 1.39.0
Date: Fri, 04 Jul 2025 15:38:43 +0000
Message-ID: <422448.patch.83956319a274@nixpkgs.nixlore.dev>
In-Reply-To: <422448@nixpkgs.nixlore.dev>
References: <422448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422448/commits/83956319a27461f6901fda98f53ae2e37399093f
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index ffa956eb1943..ceabdb69df0f 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -714,8 +714,8 @@ rec {
       "sha256-R7u4skvPRHs1DHm/Rnn98DOxJCIL5iu8uhGpGol6hoY=";
 
   mypy-boto3-kafkaconnect =
-    buildMypyBoto3Package "kafkaconnect" "1.38.0"
-      "sha256-u7FSXllB5nchYMgI0nMS+eFYIWbAwcO/P1PicInsidE=";
+    buildMypyBoto3Package "kafkaconnect" "1.39.0"
+      "sha256-5lpvww4JaOsVgO96KrBIM54l1+6lJT9pvS2ZpYFkros=";
 
   mypy-boto3-kendra =
     buildMypyBoto3Package "kendra" "1.38.0"
