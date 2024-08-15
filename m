From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] aws-sam-cli: 1.120.0 -> 1.122.0
Date: Thu, 15 Aug 2024 05:49:04 +0000
Message-ID: <334781.patch.c645256cb688@nixpkgs.nixlore.dev>
In-Reply-To: <334781@nixpkgs.nixlore.dev>
References: <334781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334781/commits/c645256cb6883251214691597dad4346c3caed55
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/aws/aws-sam-cli/compare/refs/tags/v1.120.0...v1.122.0

Changelog: https://github.com/aws/aws-sam-cli/releases/tag/v1.122.0
---
 pkgs/development/tools/aws-sam-cli/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/aws-sam-cli/default.nix b/pkgs/development/tools/aws-sam-cli/default.nix
index bc28ff15db2e..4aca0c52932e 100644
--- a/pkgs/development/tools/aws-sam-cli/default.nix
+++ b/pkgs/development/tools/aws-sam-cli/default.nix
@@ -11,14 +11,14 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "aws-sam-cli";
-  version = "1.120.0";
+  version = "1.122.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "aws";
     repo = "aws-sam-cli";
     rev = "refs/tags/v${version}";
-    hash = "sha256-XFVh7e9ooIBhWRkVovPdrSuyosBMQ84PDRjV2o0x9ns=";
+    hash = "sha256-kGU0f8rW6ZS4/Cszb/DshfJKeRaqeFwNHQz4WqDg5JI=";
   };
 
   build-system = with python3.pkgs; [ setuptools ];
