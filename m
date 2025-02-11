From: "Rebecca Turner" <rbt@sent.as>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] git-upstream: 1.2.0 -> 1.5.0
Date: Tue, 11 Feb 2025 06:12:17 +0000
Message-ID: <381077.patch.7bae65cd6bc9@nixpkgs.nixlore.dev>
In-Reply-To: <381077@nixpkgs.nixlore.dev>
References: <381077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381077/commits/7bae65cd6bc9807073d7826c8e831772815220d4
X-GitHub-Login: 9999years
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/9999years/git-upstream/compare/refs/tags/v1.2.0...v1.5.0

Changelog: https://github.com/9999years/git-upstream/releases/tag/v1.5.0
---
 pkgs/by-name/gi/git-upstream/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gi/git-upstream/package.nix b/pkgs/by-name/gi/git-upstream/package.nix
index 9c930fa1e6d3..bc93518ddff1 100644
--- a/pkgs/by-name/gi/git-upstream/package.nix
+++ b/pkgs/by-name/gi/git-upstream/package.nix
@@ -6,7 +6,7 @@
 }:
 let
   pname = "git-upstream";
-  version = "1.2.0";
+  version = "1.5.0";
 in
 rustPlatform.buildRustPackage {
   inherit pname version;
@@ -15,11 +15,11 @@ rustPlatform.buildRustPackage {
     owner = "9999years";
     repo = pname;
     tag = "v${version}";
-    hash = "sha256-GnsqZSztDLXMO4T16nfcOKMKXap88CJzJ5nObzGwhMA=";
+    hash = "sha256-ooqz2Xp/nljx2+zQsc/RjVbGG/5YTeggU6pB8lGK0o8=";
   };
 
   useFetchCargoVendor = true;
-  cargoHash = "sha256-DzRiRUCsTslldnSNByaCr5eQGKxyTSifL2duZnMTmNk=";
+  cargoHash = "sha256-oIrUjb+yJgDR5GYrG3hPLpXYJynR9eeX00emcrcjmZY=";
 
   meta = {
     homepage = "https://github.com/9999years/git-upstream";
