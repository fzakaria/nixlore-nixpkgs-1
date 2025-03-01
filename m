From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ada: 3.1.2 -> 3.1.3
Date: Sat, 01 Mar 2025 20:08:43 +0000
Message-ID: <386197.patch.86d8bf9b8094@nixpkgs.nixlore.dev>
In-Reply-To: <386197@nixpkgs.nixlore.dev>
References: <386197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386197/commits/86d8bf9b8094d64afa15e11e8bf03de0f66bf4d6
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/ada-url/ada/compare/v3.1.2...v3.1.3
---
 pkgs/by-name/ad/ada/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ad/ada/package.nix b/pkgs/by-name/ad/ada/package.nix
index d33c46df38fb..14b882d4dbbd 100644
--- a/pkgs/by-name/ad/ada/package.nix
+++ b/pkgs/by-name/ad/ada/package.nix
@@ -7,13 +7,13 @@
 
 stdenv.mkDerivation rec {
   pname = "ada";
-  version = "3.1.2";
+  version = "3.1.3";
 
   src = fetchFromGitHub {
     owner = "ada-url";
     repo = "ada";
-    rev = "v${version}";
-    hash = "sha256-GuCT6fQF50Uq36aosGoSr9gAmQ7XXuZcCfXh5/LJcPw=";
+    tag = "v${version}";
+    hash = "sha256-WQjScror93W7E8j34PbVL6FENy83MpnirTgit3/+dWw=";
   };
 
   nativeBuildInputs = [ cmake ];
