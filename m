From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] bundler: 2.6.8 -> 2.6.9
Date: Wed, 14 May 2025 20:46:47 +0000
Message-ID: <407161.patch.4a31be78fe97@nixpkgs.nixlore.dev>
In-Reply-To: <407161@nixpkgs.nixlore.dev>
References: <407161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407161/commits/4a31be78fe9775aae39361b71cc4121a25304cd6
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/rubygems/rubygems/blob/bundler-v2.6.9/bundler/CHANGELOG.md
---
 pkgs/by-name/bu/bundler/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bu/bundler/package.nix b/pkgs/by-name/bu/bundler/package.nix
index bfc2e40af13b..ba02429ae0b9 100644
--- a/pkgs/by-name/bu/bundler/package.nix
+++ b/pkgs/by-name/bu/bundler/package.nix
@@ -13,8 +13,8 @@ buildRubyGem rec {
   inherit ruby;
   name = "${gemName}-${version}";
   gemName = "bundler";
-  version = "2.6.8";
-  source.sha256 = "sha256-vemZkXKWoWLklWSULcIxLtmo0y/C97SWyV9t88/Mh6k=";
+  version = "2.6.9";
+  source.sha256 = "sha256-olZ1/70FWuEYZ2bMHhILTPYliOiKu1m5nFfiKxxVyes=";
   dontPatchShebangs = true;
 
   postFixup = ''
