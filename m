From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] taxi: Temporarily disable nixpkgs-update
Date: Sat, 26 Apr 2025 07:41:25 +0000
Message-ID: <401963.patch.72473444cc94@nixpkgs.nixlore.dev>
In-Reply-To: <401963@nixpkgs.nixlore.dev>
References: <401963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401963/commits/72473444cc947a72f25d483a31f4230ae4a412ef
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So r-ryantm won't open incorrect PRs.
---
 pkgs/by-name/ta/taxi/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ta/taxi/package.nix b/pkgs/by-name/ta/taxi/package.nix
index 1daeb516ae5b..24907948e7fc 100644
--- a/pkgs/by-name/ta/taxi/package.nix
+++ b/pkgs/by-name/ta/taxi/package.nix
@@ -22,6 +22,8 @@ stdenv.mkDerivation {
   pname = "taxi";
   version = "2.0.2-unstable-2024-12-26";
 
+  # Temporarily disable nixpkgs-update before we have a tagged release.
+  # nixpkgs-update: no auto update
   src = fetchFromGitHub {
     owner = "ellie-commons";
     repo = "taxi";
