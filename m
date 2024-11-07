From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 039/100] libchewing: canonicalise unstable version naming
Date: Thu, 07 Nov 2024 12:23:57 +0000
Message-ID: <354218.patch.bacde029861d@nixpkgs.nixlore.dev>
In-Reply-To: <354218@nixpkgs.nixlore.dev>
References: <354218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354218/commits/bacde029861d011fec66f9a4816ffaceda476246
X-GitHub-Login: yadokani389
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Prefix the "unstable" (untagged) version with the previously tagged
version number.
---
 pkgs/by-name/li/libchewing/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libchewing/package.nix b/pkgs/by-name/li/libchewing/package.nix
index 7cfa864fc06f..e40cd9ddd52e 100644
--- a/pkgs/by-name/li/libchewing/package.nix
+++ b/pkgs/by-name/li/libchewing/package.nix
@@ -2,7 +2,7 @@
 
 stdenv.mkDerivation rec {
   pname = "libchewing";
-  version = "unstable-2020-06-27";
+  version = "0.5.1-unstable-2020-06-27";
 
   src = fetchFromGitHub {
     owner = "chewing";
