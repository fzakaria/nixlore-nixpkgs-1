From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] psst: 0-unstable-2026-08-18 -> 0-unstable-2026-12-08
Date: Sat, 12 Dec 2026 10:03:25 +0000
Message-ID: <601229.patch.d9b89af4b9e4@nixpkgs.nixlore.dev>
In-Reply-To: <601229@nixpkgs.nixlore.dev>
References: <601229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601229/commits/d9b89af4b9e4cd50eed85d8056faebf62a6b65bc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212100325.2ZLcGP_P1lkiqO055kPcKGRmc0HbAaBuTHKCsbNVh-0@z>

---
 pkgs/by-name/ps/psst/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ps/psst/package.nix b/pkgs/by-name/ps/psst/package.nix
index 03302efe4745..6305cc6c7dce 100644
--- a/pkgs/by-name/ps/psst/package.nix
+++ b/pkgs/by-name/ps/psst/package.nix
@@ -33,16 +33,16 @@ let
 in
 rustPlatform.buildRustPackage {
   pname = "psst";
-  version = "0-unstable-2026-08-18";
+  version = "0-unstable-2026-12-08";
 
   src = fetchFromGitHub {
     owner = "jpochyla";
     repo = "psst";
-    rev = "3c3621aa79f820c737dd899e7e359b1359292466";
-    hash = "sha256-+Wh4dhlfF/hQhDoe/ixoYvA2yVlgUygEgMbeUgWVAG4=";
+    rev = "acc7cf891dafa6441e481d6134f6bddd63777e37";
+    hash = "sha256-0hXHgU68ZiGe3O8Ay2MZCYCtOjIoXBMUO2mJ5ee/Tfg=";
   };
 
-  cargoHash = "sha256-sJX5iMPXsKE9UmD+WOAYqWTTouSzmiDbZppPtMoGue8=";
+  cargoHash = "sha256-EKX8DDcS3ndNmGSSIb8NPZVgxQx02MtSjWdTDRYdiVY=";
 
   # specify the subdirectory of the binary crate to build from the workspace
   buildAndTestSubdir = "psst-gui";
