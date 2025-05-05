From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] whois: 5.5.23 -> 5.6.0
Date: Mon, 05 May 2025 12:31:58 +0000
Message-ID: <404358.patch.9add1502dc6d@nixpkgs.nixlore.dev>
In-Reply-To: <404358@nixpkgs.nixlore.dev>
References: <404358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404358/commits/9add1502dc6dd2e838d82630cd88ac977940cc95
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes: https://github.com/rfc1036/whois/compare/v5.5.23...v5.6.0
(cherry picked from commit b4c2b162f55dde4e896b271e3924fbd4aff39b0c)
---
 pkgs/by-name/wh/whois/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/wh/whois/package.nix b/pkgs/by-name/wh/whois/package.nix
index 7b12b26ecf9e..249f3bea1b63 100644
--- a/pkgs/by-name/wh/whois/package.nix
+++ b/pkgs/by-name/wh/whois/package.nix
@@ -11,14 +11,14 @@
 }:
 
 stdenv.mkDerivation rec {
-  version = "5.5.23";
+  version = "5.6.0";
   pname = "whois";
 
   src = fetchFromGitHub {
     owner = "rfc1036";
     repo = "whois";
     rev = "v${version}";
-    hash = "sha256-c/Mx2HXAj6mHH8rElG7+F94sSrVSL1N9HZBvaMWUjlw=";
+    hash = "sha256-NzOJMciqSY8ivvj6fBV1+w009F1zf47U1FQACSfsbUM=";
   };
 
   patches = [
