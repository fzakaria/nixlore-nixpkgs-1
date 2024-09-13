From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/17] python312Packages.mypy-boto3-emr: 1.35.0 -> 1.35.18
Date: Fri, 13 Sep 2024 12:13:04 +0000
Message-ID: <341574.patch.c945a449e6f4@nixpkgs.nixlore.dev>
In-Reply-To: <341574@nixpkgs.nixlore.dev>
References: <341574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341574/commits/c945a449e6f4a2bb1693baa49693fb1f4bcdff6c
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 123a6aa6a05a..937a14d1f72b 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -498,8 +498,8 @@ rec {
       "sha256-BlHZi/WM1rKK0QWbAYfHmdpZmgm8ZpWZPZQ4gz0k4oY=";
 
   mypy-boto3-emr =
-    buildMypyBoto3Package "emr" "1.35.0"
-      "sha256-cj5j+3q0nJItURpl3GrsGraMv5gDcwRuo+8UH4GN3tc=";
+    buildMypyBoto3Package "emr" "1.35.18"
+      "sha256-yXm2k6pDyJ1N93q6ltz6jvQy17AKpKsKhVFMpS1oGaI=";
 
   mypy-boto3-emr-containers =
     buildMypyBoto3Package "emr-containers" "1.35.4"
