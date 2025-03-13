From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/11] python312Packages.mypy-boto3-mediapackagev2: 1.37.0 -> 1.37.12
Date: Thu, 13 Mar 2025 20:22:30 +0000
Message-ID: <389636.patch.f1ecf0ff3d49@nixpkgs.nixlore.dev>
In-Reply-To: <389636@nixpkgs.nixlore.dev>
References: <389636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389636/commits/f1ecf0ff3d498abeb73aed8fd1a8f124af530a36
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 3be68a7b8a18..a6e787ca2fa0 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -878,8 +878,8 @@ rec {
       "sha256-c5KHSqJapAh71+VG8ZVltRXozAF4muW/p6d0g5EH7IQ=";
 
   mypy-boto3-mediapackagev2 =
-    buildMypyBoto3Package "mediapackagev2" "1.37.0"
-      "sha256-glhDsaa8T698uYZ3EulIPfX4YJwNxWS0rdfr8PpDA8U=";
+    buildMypyBoto3Package "mediapackagev2" "1.37.12"
+      "sha256-0rHFOkV7lFi6Q5cZV5b1jxYhSWTvL/mqb4cajRsCAeg=";
 
   mypy-boto3-mediastore =
     buildMypyBoto3Package "mediastore" "1.37.0"
