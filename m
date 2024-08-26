From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aws-c-http: 0.8.2 -> 0.8.8
Date: Mon, 26 Aug 2024 04:47:25 +0000
Message-ID: <337393.patch.d1f9c7045a50@nixpkgs.nixlore.dev>
In-Reply-To: <337393@nixpkgs.nixlore.dev>
References: <337393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337393/commits/d1f9c7045a5003207c6cf54424a7acd358940e85
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/aws-c-http/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/aws-c-http/default.nix b/pkgs/development/libraries/aws-c-http/default.nix
index ac35fd5d57b0..4d68eac6b8e3 100644
--- a/pkgs/development/libraries/aws-c-http/default.nix
+++ b/pkgs/development/libraries/aws-c-http/default.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation rec {
   pname = "aws-c-http";
-  version = "0.8.2";
+  version = "0.8.8";
 
   src = fetchFromGitHub {
     owner = "awslabs";
     repo = "aws-c-http";
     rev = "v${version}";
-    hash = "sha256-86auAZGoaYIpoTVlB9uC+nKMNt1QRNor+/68B5D36r8=";
+    hash = "sha256-TMVN72jIZ2fa7OeIDJCcfSN0sZ/mCsrsmcQUWVM+V00=";
   };
 
   nativeBuildInputs = [
