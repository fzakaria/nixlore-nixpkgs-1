From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bitwarden-cli: 2026.11.1 -> 2026.11.2
Date: Fri, 11 Dec 2026 17:57:19 +0000
Message-ID: <600936.patch.9a8e7cf665d1@nixpkgs.nixlore.dev>
In-Reply-To: <600936@nixpkgs.nixlore.dev>
References: <600936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600936/commits/9a8e7cf665d19940cec1c7d442b52b0debecaab9
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/bitwarden/clients/compare/cli-v2026.11.1...cli-v2026.11.2

Changelog: https://github.com/bitwarden/clients/releases/tag/cli-v2026.11.2
---
 pkgs/by-name/bi/bitwarden-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/bi/bitwarden-cli/package.nix b/pkgs/by-name/bi/bitwarden-cli/package.nix
index 890fdbf8532e..1e6cf70f5b0c 100644
--- a/pkgs/by-name/bi/bitwarden-cli/package.nix
+++ b/pkgs/by-name/bi/bitwarden-cli/package.nix
@@ -13,13 +13,13 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "bitwarden-cli";
-  version = "2026.11.1";
+  version = "2026.11.2";
 
   src = fetchFromGitHub {
     owner = "bitwarden";
     repo = "clients";
     tag = "cli-v${finalAttrs.version}";
-    hash = "sha256-i9XycoeIhmko7/gxzMkwkWBBDU1ySHg45wWE+xfz6xo=";
+    hash = "sha256-V3CtHi1wBHl8fpe4rgfDRT+6zFBYWn8JdWni981a4oM=";
   };
 
   postPatch = ''
@@ -29,7 +29,7 @@ buildNpmPackage (finalAttrs: {
 
   npmDepsFetcherVersion = 2;
 
-  npmDepsHash = "sha256-6YtYj+xXo29dTo7Grsf+fZ0ozomby37gMPCOPvzDh14=";
+  npmDepsHash = "sha256-qvSiUTn+EJPmRB7ljT6NmGGzYvpbpiaufRHWUUpddOc=";
 
   nativeBuildInputs = lib.optionals stdenv.hostPlatform.isDarwin [
     perl
