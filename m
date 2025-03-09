From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] pdisk: 0.9 -> 0.10
Date: Sun, 09 Mar 2025 17:42:15 +0000
Message-ID: <388480.patch.1bffa075dac8@nixpkgs.nixlore.dev>
In-Reply-To: <388480@nixpkgs.nixlore.dev>
References: <388480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388480/commits/1bffa075dac81f37fc882f24cd3483345eb64a53
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, src.hash is the same. No, that's not an error.
Apple's import of pdisk-10.tar.gz into the repo seems to have produced no changes to any of the tracked files.

Making this a bump anyway, just to get the version increase of the way.
---
 pkgs/by-name/pd/pdisk/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/pd/pdisk/package.nix b/pkgs/by-name/pd/pdisk/package.nix
index 418d08309e0c..3be86851b2c4 100644
--- a/pkgs/by-name/pd/pdisk/package.nix
+++ b/pkgs/by-name/pd/pdisk/package.nix
@@ -9,7 +9,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "pdisk";
-  version = "0.9";
+  version = "0.10";
 
   src = fetchFromGitHub {
     owner = "apple-oss-distributions";
