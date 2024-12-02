From: =?utf-8?q?Ga=C3=ABl_Reyrol?= <me@gaelreyrol.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] symfony-cli: 5.10.4 -> 5.10.5
Date: Mon, 02 Dec 2024 07:39:44 +0000
Message-ID: <361002.patch.b48508f9ba23@nixpkgs.nixlore.dev>
In-Reply-To: <361002@nixpkgs.nixlore.dev>
References: <361002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361002/commits/b48508f9ba233c1c10d6f6b3c017946ed792810b
X-GitHub-Login: gaelreyrol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/symfony-cli/symfony-cli/compare/v5.10.4...v5.10.5

Changelog: https://github.com/symfony-cli/symfony-cli/releases/tag/v5.10.5
---
 pkgs/by-name/sy/symfony-cli/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sy/symfony-cli/package.nix b/pkgs/by-name/sy/symfony-cli/package.nix
index 62fe10210b47..ec3ad41db20a 100644
--- a/pkgs/by-name/sy/symfony-cli/package.nix
+++ b/pkgs/by-name/sy/symfony-cli/package.nix
@@ -10,14 +10,14 @@
 
 buildGoModule rec {
   pname = "symfony-cli";
-  version = "5.10.4";
+  version = "5.10.5";
   vendorHash = "sha256-UqaRZPCgjiexeeylfP8p0rye6oc+rWac87p8KbVKrdc=";
 
   src = fetchFromGitHub {
     owner = "symfony-cli";
     repo = "symfony-cli";
     rev = "v${version}";
-    hash = "sha256-eyQ62cImviq+QCTFfkmwLcwFslPoXYssd2TpS9pPX48=";
+    hash = "sha256-0QYv7C3n1VtmR3OOVqIXI13MtPTJD4wBTX1NDoKP6f8=";
     leaveDotGit = true;
     postFetch = ''
       git --git-dir $out/.git log -1 --pretty=%cd --date=format:'%Y-%m-%dT%H:%M:%SZ' > $out/SOURCE_DATE
