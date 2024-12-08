From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] passepartui: 0.1.4 -> 0.1.5
Date: Sun, 08 Dec 2024 06:31:24 +0000
Message-ID: <363090.patch.320df56553f1@nixpkgs.nixlore.dev>
In-Reply-To: <363090@nixpkgs.nixlore.dev>
References: <363090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363090/commits/320df56553f1e22ee56722603af2164d63b0c7d2
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/kardwen/passepartui/releases/tag/v0.1.5
Diff: https://github.com/kardwen/passepartui/compare/v0.1.4...v0.1.5
(cherry picked from commit ff5fcb8b18771ca889d58e410ab35c2568d971a5)
---
 pkgs/by-name/pa/passepartui/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pa/passepartui/package.nix b/pkgs/by-name/pa/passepartui/package.nix
index 82b0ea62d81f..2586029487af 100644
--- a/pkgs/by-name/pa/passepartui/package.nix
+++ b/pkgs/by-name/pa/passepartui/package.nix
@@ -7,16 +7,16 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "passepartui";
-  version = "0.1.4";
+  version = "0.1.5";
 
   src = fetchFromGitHub {
     owner = "kardwen";
     repo = "passepartui";
     rev = "refs/tags/v${version}";
-    hash = "sha256-ydX+Rjpfhi0K6f8pzjqWGF0O22gBco6Iot8fXSFNG5c=";
+    hash = "sha256-/rYdOurPlpGKCMAXTAhoWRn4NU3usPpJmef3f8V8EQA=";
   };
 
-  cargoHash = "sha256-/lgEQ6PmHagt8TlGUV2A95MbV8IQzUwyQ/UkoaGIVHE=";
+  cargoHash = "sha256-8TmrsRbFC1TyoiUNVVTEdvDLj0BIJmqM00OoPLpaoFQ=";
 
   passthru = {
     updateScript = nix-update-script { };
