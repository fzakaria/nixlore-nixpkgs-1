From: "ocfox" <i@ocfox.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] showmethekey: 1.15.1 -> 1.16.0
Date: Mon, 18 Nov 2024 10:41:57 +0000
Message-ID: <356920.patch.347a3dd6b4ad@nixpkgs.nixlore.dev>
In-Reply-To: <356920@nixpkgs.nixlore.dev>
References: <356920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356920/commits/347a3dd6b4ad5d505d1d510d853cdf3c309c6f7f
X-GitHub-Login: ocfox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/AlynxZhou/showmethekey/compare/refs/tags/v1.15.1...v1.16.0

Changelog: https://github.com/AlynxZhou/showmethekey/releases/tag/v1.16.0
---
 pkgs/by-name/sh/showmethekey/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sh/showmethekey/package.nix b/pkgs/by-name/sh/showmethekey/package.nix
index 3b9bbca688d8..dfc52587d085 100644
--- a/pkgs/by-name/sh/showmethekey/package.nix
+++ b/pkgs/by-name/sh/showmethekey/package.nix
@@ -15,13 +15,13 @@
 
 stdenv.mkDerivation rec {
   pname = "showmethekey";
-  version = "1.15.1";
+  version = "1.16.0";
 
   src = fetchFromGitHub {
     owner = "AlynxZhou";
     repo = "showmethekey";
     rev = "refs/tags/v${version}";
-    hash = "sha256-odlIgWFmhDqju7U5Y9q6apUEAqZUvMUA7/eU7LMltQs=";
+    hash = "sha256-eEbpQVfp1Q40+O7uZazKz8aHSPwfLBwEBemyd6jJAgs=";
   };
 
   nativeBuildInputs = [
