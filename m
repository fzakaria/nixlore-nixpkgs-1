From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 066/100] python312Packages.mypy-boto3-ivs: 1.37.0 -> 1.38.0
Date: Wed, 23 Apr 2025 07:25:29 +0000
Message-ID: <401049.patch.34d85a2686ab@nixpkgs.nixlore.dev>
In-Reply-To: <401049@nixpkgs.nixlore.dev>
References: <401049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401049/commits/34d85a2686ab5178019d29ca3c57954a925f6de9
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 7b99542acba4..ca6ccba0a762 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -698,8 +698,8 @@ rec {
       "sha256-a/BCXDBZ3iKLSs/D8ZhGf4zC/HWiBEUbiV0TfQrtLjo=";
 
   mypy-boto3-ivs =
-    buildMypyBoto3Package "ivs" "1.37.0"
-      "sha256-62NDO0fNYeXWPqgst4EtVywX55vN5x7+1Qv2Q0IxxKg=";
+    buildMypyBoto3Package "ivs" "1.38.0"
+      "sha256-FdGvtAvQGv9Aqho48WB/6+LYchVetmrjQ0i/GJrdvx4=";
 
   mypy-boto3-ivs-realtime =
     buildMypyBoto3Package "ivs-realtime" "1.37.12"
