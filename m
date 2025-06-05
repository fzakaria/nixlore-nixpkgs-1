From: "Caden Parajuli" <caden.parajuli@member.fsf.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lokinet: 0.9.11 -> 0.9.13
Date: Thu, 05 Jun 2025 06:25:17 +0000
Message-ID: <414152.patch.d06c29080763@nixpkgs.nixlore.dev>
In-Reply-To: <414152@nixpkgs.nixlore.dev>
References: <414152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414152/commits/d06c29080763ad8de07d0bee210e112faa1c647e
X-GitHub-Login: caden-parajuli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/oxen-io/lokinet/releases/tag/v0.9.13
Diff: https://github.com/oxen-io/lokinet/compare/v0.9.11...v0.9.13
---
 pkgs/by-name/lo/lokinet/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/lo/lokinet/package.nix b/pkgs/by-name/lo/lokinet/package.nix
index e9a143f3c6d1..71814f6431be 100644
--- a/pkgs/by-name/lo/lokinet/package.nix
+++ b/pkgs/by-name/lo/lokinet/package.nix
@@ -26,14 +26,14 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "lokinet";
-  version = "0.9.11";
+  version = "0.9.13";
 
   src = fetchFromGitHub {
     owner = "oxen-io";
     repo = "lokinet";
     tag = "v${version}";
     fetchSubmodules = true;
-    hash = "sha256-aVFLDGTbRUOw2XWDpl+ojwHBG7c0miGeoKMLwMpqVtg=";
+    hash = "sha256-6TVMuT4O8zJj97873BTsR1PJU8NaBgYr/nBkc/EfQuQ=";
   };
 
   patches = [
