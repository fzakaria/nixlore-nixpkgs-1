From: =?utf-8?q?Ga=C3=ABl_Reyrol?= <me@gaelreyrol.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] symfony-cli: 5.7.5 -> 5.7.6
Date: Mon, 18 Dec 2023 09:29:44 +0000
Message-ID: <275164.patch.f094289e005e@nixpkgs.nixlore.dev>
In-Reply-To: <275164@nixpkgs.nixlore.dev>
References: <275164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275164/commits/f094289e005efeb17070abc96d671855937b7257
X-GitHub-Login: gaelreyrol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/symfony-cli/symfony-cli/compare/v5.7.5...v5.7.6

Changelog: https://github.com/symfony-cli/symfony-cli/releases/tag/v5.7.6
---
 pkgs/development/tools/symfony-cli/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/symfony-cli/default.nix b/pkgs/development/tools/symfony-cli/default.nix
index 56602369245f..9c75e6d66234 100644
--- a/pkgs/development/tools/symfony-cli/default.nix
+++ b/pkgs/development/tools/symfony-cli/default.nix
@@ -8,14 +8,14 @@
 
 buildGoModule rec {
   pname = "symfony-cli";
-  version = "5.7.5";
-  vendorHash = "sha256-2+Q93tm3ooOd/m6aUWAwFGh5CzARPNISNx0Tcrjc7NY=";
+  version = "5.7.6";
+  vendorHash = "sha256-GuLcevYEM+neWAJoNBZrAVzVxdaLFFi9nubXGzp4EXw=";
 
   src = fetchFromGitHub {
     owner = "symfony-cli";
     repo = "symfony-cli";
     rev = "v${version}";
-    hash = "sha256-Zz2akBfrhuC2lOZdvpjDFwlxWd4NUhfoAPkoLpFLzwk=";
+    hash = "sha256-HMyq4raB6pPtx4DEJlcSM2+jlw7KWJW72RRVdG2wvn0=";
   };
 
   ldflags = [
