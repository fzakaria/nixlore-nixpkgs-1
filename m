From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aws-c-http: 0.8.2 -> 0.8.10
Date: Thu, 19 Sep 2024 08:07:29 +0000
Message-ID: <342980.patch.6881a1ecac82@nixpkgs.nixlore.dev>
In-Reply-To: <342980@nixpkgs.nixlore.dev>
References: <342980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342980/commits/6881a1ecac82c77a1e8ddbd6b359768f4fc6b6a6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/aws-c-http/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/aws-c-http/default.nix b/pkgs/development/libraries/aws-c-http/default.nix
index ac35fd5d57b0..2f154573dd84 100644
--- a/pkgs/development/libraries/aws-c-http/default.nix
+++ b/pkgs/development/libraries/aws-c-http/default.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation rec {
   pname = "aws-c-http";
-  version = "0.8.2";
+  version = "0.8.10";
 
   src = fetchFromGitHub {
     owner = "awslabs";
     repo = "aws-c-http";
     rev = "v${version}";
-    hash = "sha256-86auAZGoaYIpoTVlB9uC+nKMNt1QRNor+/68B5D36r8=";
+    hash = "sha256-61BcY/wrktbXD0fNESygfCeKRFvUxzyLHfTrEI/CNIg=";
   };
 
   nativeBuildInputs = [
