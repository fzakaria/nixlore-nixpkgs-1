From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/12] python312Packages.mypy-boto3-ce: 1.35.68 -> 1.35.86
Date: Sat, 21 Dec 2024 21:02:04 +0000
Message-ID: <367214.patch.aca9d789d084@nixpkgs.nixlore.dev>
In-Reply-To: <367214@nixpkgs.nixlore.dev>
References: <367214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367214/commits/aca9d789d084108179a16cae7687a7fdcb5e2ae3
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 0b8764a2d6a5..3795c4f1031e 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -182,8 +182,8 @@ rec {
       "sha256-nTDolrp3tPUk3GjeqCqb4HRN35H2tRY/taJ/1Zr5KDU=";
 
   mypy-boto3-ce =
-    buildMypyBoto3Package "ce" "1.35.68"
-      "sha256-TQ6Ei1zMJ1iceZqHeBstyQGc/jAlVNeRyDZBhJnZsbU=";
+    buildMypyBoto3Package "ce" "1.35.86"
+      "sha256-4pAaZeVxvbZd9aEvRlGycY8ITkGtSaF858Lh51s24Cg=";
 
   mypy-boto3-chime =
     buildMypyBoto3Package "chime" "1.35.0"
