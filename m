From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 059/100] python312Packages.mypy-boto3-iotevents: 1.35.0 -> 1.35.93
Date: Tue, 07 Jan 2025 08:44:58 +0000
Message-ID: <371726.patch.262d67ba4696@nixpkgs.nixlore.dev>
In-Reply-To: <371726@nixpkgs.nixlore.dev>
References: <371726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371726/commits/262d67ba4696fa922831a8f7c16276258edb777a
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index be6782c0ecaa..cf91720dbf2b 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -662,8 +662,8 @@ rec {
       "sha256-poktyeSfAizee/UbmnyvgkKOMN4PKtnlnJWYuIbmQmk=";
 
   mypy-boto3-iotevents =
-    buildMypyBoto3Package "iotevents" "1.35.0"
-      "sha256-NApPJ95ciwJF400DGuTHm/xeeorYcyc5iXejPwJ9nUY=";
+    buildMypyBoto3Package "iotevents" "1.35.93"
+      "sha256-vr/U3mjDol42+heZBKgAGcCoy4RLOK5wUauflCXl418=";
 
   mypy-boto3-iotevents-data =
     buildMypyBoto3Package "iotevents-data" "1.35.0"
