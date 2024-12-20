From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] webdav: 5.6.1 -> 5.7.0
Date: Fri, 20 Dec 2024 10:11:56 +0000
Message-ID: <366764.patch.1266459a621a@nixpkgs.nixlore.dev>
In-Reply-To: <366764@nixpkgs.nixlore.dev>
References: <366764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366764/commits/1266459a621ab6999d56f345003323622d593f91
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/hacdias/webdav/compare/v5.6.1...v5.7.0
---
 pkgs/by-name/we/webdav/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/we/webdav/package.nix b/pkgs/by-name/we/webdav/package.nix
index 6bfe20a1ed7f..da51f09c5939 100644
--- a/pkgs/by-name/we/webdav/package.nix
+++ b/pkgs/by-name/we/webdav/package.nix
@@ -2,16 +2,16 @@
 
 buildGo123Module rec {
   pname = "webdav";
-  version = "5.6.1";
+  version = "5.7.0";
 
   src = fetchFromGitHub {
     owner = "hacdias";
     repo = "webdav";
     rev = "v${version}";
-    sha256 = "sha256-PlxJD2PWJ+/nmzHtfeKmzDgFMVrR9qZasH5OwlkFT44=";
+    sha256 = "sha256-vQLYg7qqNO3b/93fO6/zydsakfvyfYSsCUGwNPF6PXY=";
   };
 
-  vendorHash = "sha256-e7db4YIosYES6x8AUmRgnVLezMeWq6ni/ltZ65+zkQk=";
+  vendorHash = "sha256-x5CUy46c4SunzMw/v2DWpdahuXFZnJdGInQ0lSho/es=";
 
   __darwinAllowLocalNetworking = true;
 
