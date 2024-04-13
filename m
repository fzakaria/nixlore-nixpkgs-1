From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 068/100] python312Packages.mypy-boto3-kendra-ranking: 1.34.0 -> 1.35.0
Date: Sat, 13 Apr 2024 18:29:21 +0000
Message-ID: <303877.patch.0d9900231661@nixpkgs.nixlore.dev>
In-Reply-To: <303877@nixpkgs.nixlore.dev>
References: <303877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303877/commits/0d9900231661a5e77fc0545b02b132ba1404cb1d
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index e63aa00d2fdc..269ce1753df4 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -739,8 +739,8 @@ rec {
       "sha256-fnpRggcnA4mhk1vU7I0x+nn6wvx9PQ5Gi/WckSgfZ7c=";
 
   mypy-boto3-kendra-ranking =
-    buildMypyBoto3Package "kendra-ranking" "1.34.0"
-      "sha256-hbemz5ECtfP3oi645lZT7CCx31yg8MNqbAD32Am6l1U=";
+    buildMypyBoto3Package "kendra-ranking" "1.35.0"
+      "sha256-lBZ9MJQsuM0vRyrDcelDXTIhP9sex6CjnRjYY3qjIdE=";
 
   mypy-boto3-keyspaces =
     buildMypyBoto3Package "keyspaces" "1.34.45"
