From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 061/100] python3Packages.mypy-boto3-opensearch: 1.44.13 -> 1.44.23
Date: Fri, 11 Dec 2026 15:52:45 +0000
Message-ID: <600860.patch.1fa4e4671583@nixpkgs.nixlore.dev>
In-Reply-To: <600860@nixpkgs.nixlore.dev>
References: <600860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600860/commits/1fa4e4671583794f4bd501b7cd1acc7b04867405
X-GitHub-Login: daniellaing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 82abd7762ec9..6584433a9ef6 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -966,8 +966,8 @@ in
       "sha256-yaIaous4FESkWBRwcaDifcwuxYUHE3WMRoV8ZSNwheE=";
 
   mypy-boto3-opensearch =
-    buildMypyBoto3Package "opensearch" "1.44.13"
-      "sha256-FI2gjU1yY5/9avDso7Ist13RabFZYr4dnf+nw02zdv4=";
+    buildMypyBoto3Package "opensearch" "1.44.23"
+      "sha256-sjybNS97/vV/1L9Qte0iv20tu1opIfY58ugvueYooXE=";
 
   mypy-boto3-opensearchserverless =
     buildMypyBoto3Package "opensearchserverless" "1.44.0"
