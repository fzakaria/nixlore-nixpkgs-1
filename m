From: "Keegan Carruthers-Smith" <keegan.csmith@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] amp-cli: fix homepage URL
Date: Thu, 22 May 2025 11:00:30 +0000
Message-ID: <409716.patch.845134719941@nixpkgs.nixlore.dev>
In-Reply-To: <409716@nixpkgs.nixlore.dev>
References: <409716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409716/commits/845134719941b3a2087842eae23e521d67e35ad5
X-GitHub-Login: keegancsmith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The GitHub link is to a (currently) private repository.
---
 pkgs/by-name/am/amp-cli/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/am/amp-cli/package.nix b/pkgs/by-name/am/amp-cli/package.nix
index 0774eaddc0c4..0e7021fd0d6d 100644
--- a/pkgs/by-name/am/amp-cli/package.nix
+++ b/pkgs/by-name/am/amp-cli/package.nix
@@ -72,7 +72,7 @@ buildNpmPackage rec {
 
   meta = {
     description = "Amp is an AI coding agent, in research preview from Sourcegraph. This is the CLI for Amp.";
-    homepage = "https://github.com/sourcegraph/amp";
+    homepage = "https://ampcode.com/";
     downloadPage = "https://www.npmjs.com/package/@sourcegraph/amp";
     license = lib.licenses.unfree;
     maintainers = with lib.maintainers; [
