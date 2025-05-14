From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] bundler: 2.6.6 -> 2.6.9
Date: Wed, 14 May 2025 20:24:45 +0000
Message-ID: <407154.patch.29d197f19224@nixpkgs.nixlore.dev>
In-Reply-To: <407154@nixpkgs.nixlore.dev>
References: <407154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407154/commits/29d197f19224b50256f7acbe221dfca804e204e6
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/rubygems/rubygems/blob/bundler-v2.6.9/bundler/CHANGELOG.md
---
 pkgs/by-name/bu/bundler/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bu/bundler/package.nix b/pkgs/by-name/bu/bundler/package.nix
index dd606e28e00b..ba02429ae0b9 100644
--- a/pkgs/by-name/bu/bundler/package.nix
+++ b/pkgs/by-name/bu/bundler/package.nix
@@ -13,8 +13,8 @@ buildRubyGem rec {
   inherit ruby;
   name = "${gemName}-${version}";
   gemName = "bundler";
-  version = "2.6.6";
-  source.sha256 = "sha256-gysquNKtbj0nUTj7ZA3z021IGOFC0Tsne0SIZxG4l2E=";
+  version = "2.6.9";
+  source.sha256 = "sha256-olZ1/70FWuEYZ2bMHhILTPYliOiKu1m5nFfiKxxVyes=";
   dontPatchShebangs = true;
 
   postFixup = ''
