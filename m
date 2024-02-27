From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libtiff: drop maintainership
Date: Tue, 27 Feb 2024 13:04:51 +0000
Message-ID: <291832.patch.1f08ba8d5e76@nixpkgs.nixlore.dev>
In-Reply-To: <291832@nixpkgs.nixlore.dev>
References: <291832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291832/commits/1f08ba8d5e7683482898e289de5dfcf84a6cc8ea
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I added myself as a maintainer here, I thought it would be way
less work than it turns out to be, because I didn't realise how
vulnerability-prone libtiff is.  I basically haven't been maintaining
it at all, so let's reflect reality.

(cherry picked from commit 411fd474e120d9d6f7640c1f3894cfd665866320)
---
 pkgs/development/libraries/libtiff/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/libraries/libtiff/default.nix b/pkgs/development/libraries/libtiff/default.nix
index 22b0f8af2043..8e735369e076 100644
--- a/pkgs/development/libraries/libtiff/default.nix
+++ b/pkgs/development/libraries/libtiff/default.nix
@@ -85,7 +85,6 @@ stdenv.mkDerivation rec {
     description = "Library and utilities for working with the TIFF image file format";
     homepage = "https://libtiff.gitlab.io/libtiff";
     changelog = "https://libtiff.gitlab.io/libtiff/v${version}.html";
-    maintainers = with maintainers; [ qyliss ];
     license = licenses.libtiff;
     platforms = platforms.unix;
   };
