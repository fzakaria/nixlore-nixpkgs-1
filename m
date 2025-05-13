From: "Fernando Rodrigues" <alpha@sigmasquadron.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.guestfs: 1.40.1 -> 1.40.2
Date: Tue, 13 May 2025 00:16:21 +0000
Message-ID: <406620.patch.60db58a5f5e3@nixpkgs.nixlore.dev>
In-Reply-To: <406620@nixpkgs.nixlore.dev>
References: <406620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406620/commits/60db58a5f5e382d42f143f2b2812e02b376d75e8
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like this release refactors a bunch of deprecated python code,
which in turn fixes the build. Still doesn't work on 3.13 though.

Signed-off-by: Fernando Rodrigues <alpha@sigmasquadron.net>
---
 pkgs/development/python-modules/guestfs/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/guestfs/default.nix b/pkgs/development/python-modules/guestfs/default.nix
index 8c10cb697ef5..fd236d63c444 100644
--- a/pkgs/development/python-modules/guestfs/default.nix
+++ b/pkgs/development/python-modules/guestfs/default.nix
@@ -8,12 +8,12 @@
 
 buildPythonPackage rec {
   pname = "guestfs";
-  version = "1.40.1";
+  version = "1.40.2";
   format = "setuptools";
 
   src = fetchurl {
     url = "http://download.libguestfs.org/python/guestfs-${version}.tar.gz";
-    sha256 = "06a4b5xf1rkhnzfvck91n0z9mlkrgy90s9na5a8da2g4p776lhkf";
+    hash = "sha256-GCKwkhrIXPz0hPrwe3YrhlEr6TuDYQivDzpMlZ+CAzI=";
   };
 
   propagatedBuildInputs = [
