From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] bundler: 2.6.6 -> 2.6.8
Date: Fri, 09 May 2025 12:46:02 +0000
Message-ID: <405560.patch.0d754b5fdc9f@nixpkgs.nixlore.dev>
In-Reply-To: <405560@nixpkgs.nixlore.dev>
References: <405560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405560/commits/0d754b5fdc9f56b25fa2a7ae96d18b454dc4e6f1
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/rubygems/rubygems/blob/bundler-v2.6.8/bundler/CHANGELOG.md
---
 pkgs/by-name/bu/bundler/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bu/bundler/package.nix b/pkgs/by-name/bu/bundler/package.nix
index dd606e28e00b..bfc2e40af13b 100644
--- a/pkgs/by-name/bu/bundler/package.nix
+++ b/pkgs/by-name/bu/bundler/package.nix
@@ -13,8 +13,8 @@ buildRubyGem rec {
   inherit ruby;
   name = "${gemName}-${version}";
   gemName = "bundler";
-  version = "2.6.6";
-  source.sha256 = "sha256-gysquNKtbj0nUTj7ZA3z021IGOFC0Tsne0SIZxG4l2E=";
+  version = "2.6.8";
+  source.sha256 = "sha256-vemZkXKWoWLklWSULcIxLtmo0y/C97SWyV9t88/Mh6k=";
   dontPatchShebangs = true;
 
   postFixup = ''
