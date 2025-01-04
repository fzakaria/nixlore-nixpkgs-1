From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nix-forecast: 0.1.0 -> 0.2.0
Date: Sat, 04 Jan 2025 07:21:17 +0000
Message-ID: <370798.patch.408458dc18bd@nixpkgs.nixlore.dev>
In-Reply-To: <370798@nixpkgs.nixlore.dev>
References: <370798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370798/commits/408458dc18bd1e7a4f3d54346cd1c0616a791d7b
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/getchoo/nix-forecast/compare/refs/tags/v0.1.0...v0.2.0

Changelog: https://github.com/getchoo/nix-forecast/releases/tag/0.2.0

Ref: af240f2fd5a2b0aa2398da4618b1515ff46d4ab6
---
 pkgs/by-name/ni/nix-forecast/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ni/nix-forecast/package.nix b/pkgs/by-name/ni/nix-forecast/package.nix
index d19e55a54a0d..8171e0f6a2eb 100644
--- a/pkgs/by-name/ni/nix-forecast/package.nix
+++ b/pkgs/by-name/ni/nix-forecast/package.nix
@@ -11,16 +11,16 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "nix-forecast";
-  version = "0.1.0";
+  version = "0.2.0";
 
   src = fetchFromGitHub {
     owner = "getchoo";
     repo = "nix-forecast";
-    rev = "refs/tags/v${version}";
-    hash = "sha256-jfS7DXEIVHihC0/kH9W8ZJDOjoWuxdRvLMfzknElvrg=";
+    tag = "v${version}";
+    hash = "sha256-kNSH2QbryNAfZXILQzMk9MHDzX4420KyQJOKW0Xrl7c=";
   };
 
-  cargoHash = "sha256-EHqHdcMI1K7DqhmFfr0ipfAsyM7cP9/22bMs4uIV2To=";
+  cargoHash = "sha256-C5KPOwGD8jFqRuN6h1G6yO4lkl7t+RMzAE45r5d5lI0=";
 
   nativeBuildInputs = [
     installShellFiles
