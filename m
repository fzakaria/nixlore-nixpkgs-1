From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.base64io: 1.0.3-unstable-2024-06-24 -> 1.0.3-unstable-2025-01-09
Date: Sun, 19 Jan 2025 13:51:09 +0000
Message-ID: <375064.patch.fe637e0213e9@nixpkgs.nixlore.dev>
In-Reply-To: <375064@nixpkgs.nixlore.dev>
References: <375064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375064/commits/fe637e0213e9c9a9ddbd21f7cf9f73940ecedb35
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/base64io/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/base64io/default.nix b/pkgs/development/python-modules/base64io/default.nix
index ab442ae90fa4..26a0085092a1 100644
--- a/pkgs/development/python-modules/base64io/default.nix
+++ b/pkgs/development/python-modules/base64io/default.nix
@@ -11,7 +11,7 @@
 
 buildPythonPackage rec {
   pname = "base64io";
-  version = "1.0.3-unstable-2024-06-24";
+  version = "1.0.3-unstable-2025-01-09";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
@@ -19,8 +19,8 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "aws";
     repo = "base64io-python";
-    rev = "f3dd88bf0db6eb412c55ff579f0aa9f39d970c41";
-    hash = "sha256-znQlPlS+jzPiHNBvnDnZ8l1pZP6iuYqExDlPii4dJwM=";
+    rev = "1bd47f7f8cfeeff654ea0edda3fbb69f840ccd05";
+    hash = "sha256-1MUWjFFitJ3nqvVwAQYcAVVPhPs6NEgq7t/mI71u2Bk=";
   };
 
   build-system = [ setuptools ];
