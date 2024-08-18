From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tfsec: 1.28.9 -> 1.28.10
Date: Sun, 18 Aug 2024 18:11:18 +0000
Message-ID: <335655.patch.2c0944394ac8@nixpkgs.nixlore.dev>
In-Reply-To: <335655@nixpkgs.nixlore.dev>
References: <335655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335655/commits/2c0944394ac8f99e1e096f88371145d4cb8af01b
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/aquasecurity/tfsec/compare/refs/tags/v1.28.9...v1.28.10

Changelog: https://github.com/aquasecurity/tfsec/releases/tag/v1.28.10
---
 pkgs/development/tools/analysis/tfsec/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/analysis/tfsec/default.nix b/pkgs/development/tools/analysis/tfsec/default.nix
index 3a97b63216b5..0865a3b7ae79 100644
--- a/pkgs/development/tools/analysis/tfsec/default.nix
+++ b/pkgs/development/tools/analysis/tfsec/default.nix
@@ -6,7 +6,7 @@
 
 buildGoModule rec {
   pname = "tfsec";
-  version = "1.28.9";
+  version = "1.28.10";
 
   src = fetchFromGitHub {
     owner = "aquasecurity";
