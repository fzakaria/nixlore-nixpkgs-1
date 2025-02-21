From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 031/100] python312Packages.mypy-boto3-support: 1.36.0 -> 1.37.0
Date: Fri, 21 Feb 2025 02:54:07 +0000
Message-ID: <383826.patch.1bb656a56b4c@nixpkgs.nixlore.dev>
In-Reply-To: <383826@nixpkgs.nixlore.dev>
References: <383826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383826/commits/1bb656a56b4ccbf7853a1d010c4d3296fcebf040
X-GitHub-Login: siphc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 897160b456ed..42ec7adee5b3 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -1334,8 +1334,8 @@ rec {
       "sha256-SnXlBwReZAM7px6zEif1iY+nRFsnnrWNRf2SDZW+yqA=";
 
   mypy-boto3-support =
-    buildMypyBoto3Package "support" "1.36.0"
-      "sha256-FUE+oSeW6pZPsssvMUXNasYq5PiWbdG7iTBpFw+IE3c=";
+    buildMypyBoto3Package "support" "1.37.0"
+      "sha256-JBCoU6G8j0afes9TuOKzCjuAlfmFcF7k3930d7b9YGE=";
 
   mypy-boto3-support-app =
     buildMypyBoto3Package "support-app" "1.36.0"
