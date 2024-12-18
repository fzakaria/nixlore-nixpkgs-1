From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 31/31] python312Packages.mypy-boto3-transfer: 1.35.72 -> 1.35.84
Date: Wed, 18 Dec 2024 22:20:13 +0000
Message-ID: <366352.patch.7c233392dd7d@nixpkgs.nixlore.dev>
In-Reply-To: <366352@nixpkgs.nixlore.dev>
References: <366352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366352/commits/7c233392dd7d94a57460b6ad2df5e20222bbfe40
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 321bf5912d40..f5df97eb9428 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -1370,8 +1370,8 @@ rec {
       "sha256-pRyowqpW9cqiZe0aCDvcJAqIaRkEhG8DFRxP89daIPo=";
 
   mypy-boto3-transfer =
-    buildMypyBoto3Package "transfer" "1.35.72"
-      "sha256-1lLzmlLLKOVAWu49Sc6QdWkpJ+nC/yX5VMgQORhVjew=";
+    buildMypyBoto3Package "transfer" "1.35.84"
+      "sha256-T0ezy1Tea/pMqnv6Xo+LswIrQUfcijKY0z6y6xH294g=";
 
   mypy-boto3-translate =
     buildMypyBoto3Package "translate" "1.35.0"
