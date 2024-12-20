From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] webdav: 5.4.4 -> 5.6.1
Date: Fri, 20 Dec 2024 10:11:55 +0000
Message-ID: <366764.patch.e1632ab9e1b4@nixpkgs.nixlore.dev>
In-Reply-To: <366764@nixpkgs.nixlore.dev>
References: <366764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366764/commits/e1632ab9e1b498cb82b03abe422122c2508d851b
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/hacdias/webdav/compare/v5.4.4...v5.6.1
---
 pkgs/by-name/we/webdav/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/we/webdav/package.nix b/pkgs/by-name/we/webdav/package.nix
index d0f0f921e474..6bfe20a1ed7f 100644
--- a/pkgs/by-name/we/webdav/package.nix
+++ b/pkgs/by-name/we/webdav/package.nix
@@ -2,16 +2,16 @@
 
 buildGo123Module rec {
   pname = "webdav";
-  version = "5.4.4";
+  version = "5.6.1";
 
   src = fetchFromGitHub {
     owner = "hacdias";
     repo = "webdav";
     rev = "v${version}";
-    sha256 = "sha256-8T/CRIVB4jW9kJ26om6fcm/khfzqdYCWbhJIIRZlMC0=";
+    sha256 = "sha256-PlxJD2PWJ+/nmzHtfeKmzDgFMVrR9qZasH5OwlkFT44=";
   };
 
-  vendorHash = "sha256-f/Og0FkuaeUJ4bjqeUXVacIWnp6uiod7s146iKDSMgU=";
+  vendorHash = "sha256-e7db4YIosYES6x8AUmRgnVLezMeWq6ni/ltZ65+zkQk=";
 
   __darwinAllowLocalNetworking = true;
 
