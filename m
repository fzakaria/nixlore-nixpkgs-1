From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] webdav: 5.7.3 -> 5.7.4
Date: Thu, 20 Mar 2025 01:25:10 +0000
Message-ID: <391431.patch.5da404a5bdf6@nixpkgs.nixlore.dev>
In-Reply-To: <391431@nixpkgs.nixlore.dev>
References: <391431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391431/commits/5da404a5bdf6dcc61010dd7ff86ae967ff9ae7c5
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changelog: https://github.com/hacdias/webdav/releases/tag/v5.7.4
---
 pkgs/by-name/we/webdav/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/we/webdav/package.nix b/pkgs/by-name/we/webdav/package.nix
index 1e30d40a9776..ab060dce9ad7 100644
--- a/pkgs/by-name/we/webdav/package.nix
+++ b/pkgs/by-name/we/webdav/package.nix
@@ -1,17 +1,17 @@
-{ lib, fetchFromGitHub, buildGo123Module }:
+{ lib, fetchFromGitHub, buildGoModule }:
 
-buildGo123Module rec {
+buildGoModule rec {
   pname = "webdav";
-  version = "5.7.3";
+  version = "5.7.4";
 
   src = fetchFromGitHub {
     owner = "hacdias";
     repo = "webdav";
     tag = "v${version}";
-    hash = "sha256-f/EYuaLuF9HuoC2S4JHjtgau2ZmOocRIAtxXqnUpUE8=";
+    hash = "sha256-f4Z5DiwrcF18ZSfDeSf1kwQIRmVNK4K5WrkQJYfquIs=";
   };
 
-  vendorHash = "sha256-x5CUy46c4SunzMw/v2DWpdahuXFZnJdGInQ0lSho/es=";
+  vendorHash = "sha256-8M25/Pfu175CYsO+bvLN5wxT7OciUUt7iQV0BkezTVw=";
 
   __darwinAllowLocalNetworking = true;
 
