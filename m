From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tuisky: 0.1.3 -> 0.1.5
Date: Wed, 20 Nov 2024 07:56:27 +0000
Message-ID: <357492.patch.1c5a8e39c91c@nixpkgs.nixlore.dev>
In-Reply-To: <357492@nixpkgs.nixlore.dev>
References: <357492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357492/commits/1c5a8e39c91c49ee78417c528f1ad1e6e964ba33
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/sugyan/tuisky/compare/refs/tags/v0.1.3...v0.1.5

Changelog: https://github.com/sugyan/tuisky/blob/v0.1.5/CHANGELOG.md
---
 pkgs/by-name/tu/tuisky/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tu/tuisky/package.nix b/pkgs/by-name/tu/tuisky/package.nix
index 76a045ebd204..b20fd69b137b 100644
--- a/pkgs/by-name/tu/tuisky/package.nix
+++ b/pkgs/by-name/tu/tuisky/package.nix
@@ -10,16 +10,16 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "tuisky";
-  version = "0.1.3";
+  version = "0.1.5";
 
   src = fetchFromGitHub {
     owner = "sugyan";
     repo = "tuisky";
     rev = "refs/tags/v${version}";
-    hash = "sha256-TsxERi+xxWk6SJwIxMgqiYCAUrDLzZXPL1xQCIXtUr0=";
+    hash = "sha256-phadkJgSvizSNPvrVaYu/+y1uAj6fmb9JQLdj0dEQIg=";
   };
 
-  cargoHash = "sha256-p6Yqg4HdkviuOuYMGEPXyySduiS47aPOshr5iXE+f+A=";
+  cargoHash = "sha256-jI4HKn8HalEnBCuFR8/auTqi8M1qt25MS3h/b1pf3BA=";
 
   nativeBuildInputs = [
     pkg-config
