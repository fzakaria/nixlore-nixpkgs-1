From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/11] aws-c-cal: 0.6.0 -> 0.6.7
Date: Thu, 19 Oct 2023 13:14:15 +0000
Message-ID: <262060.patch.23e7f78c4113@nixpkgs.nixlore.dev>
In-Reply-To: <262060@nixpkgs.nixlore.dev>
References: <262060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262060/commits/23e7f78c41137065c712057a9032cbe7ef3a043c
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/awslabs/aws-c-cal/compare/v0.6.0...v0.6.7
---
 pkgs/development/libraries/aws-c-cal/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/aws-c-cal/default.nix b/pkgs/development/libraries/aws-c-cal/default.nix
index a76ee7ab003c..85f386dce905 100644
--- a/pkgs/development/libraries/aws-c-cal/default.nix
+++ b/pkgs/development/libraries/aws-c-cal/default.nix
@@ -2,13 +2,13 @@
 
 stdenv.mkDerivation rec {
   pname = "aws-c-cal";
-  version = "0.6.0";
+  version = "0.6.7";
 
   src = fetchFromGitHub {
     owner = "awslabs";
     repo = pname;
     rev = "v${version}";
-    sha256 = "sha256-qsYQViMto5j6piCg6gBjzFfPJlLkJt4949o217QsV6Q=";
+    sha256 = "sha256-21utcyQjEJBZlA+BB5gZIVmF1zyTE3FPWDQssDPoVbo=";
   };
 
   nativeBuildInputs = [ cmake ];
