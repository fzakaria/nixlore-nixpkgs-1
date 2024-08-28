From: "John Garcia" <jgarcia3788@yahoo.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] docfd: 7.0.0 -> 8.0.1
Date: Wed, 28 Aug 2024 11:22:26 +0000
Message-ID: <337919.patch.e049c50c2d1f@nixpkgs.nixlore.dev>
In-Reply-To: <337919@nixpkgs.nixlore.dev>
References: <337919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337919/commits/e049c50c2d1ff05c7c321c27c7ba781a7c4c394a
X-GitHub-Login: chewblacka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/docfd/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/do/docfd/package.nix b/pkgs/by-name/do/docfd/package.nix
index 3636296b8de4..b6c099267ce2 100644
--- a/pkgs/by-name/do/docfd/package.nix
+++ b/pkgs/by-name/do/docfd/package.nix
@@ -21,7 +21,7 @@ let
 in
 buildDunePackage' rec {
   pname = "docfd";
-  version = "7.0.0";
+  version = "8.0.1";
 
   minimalOCamlVersion = "5.1";
 
@@ -29,7 +29,7 @@ buildDunePackage' rec {
     owner = "darrenldl";
     repo = "docfd";
     rev = version;
-    hash = "sha256-R/UOA1rf9NnEQQWn/ToCZuUSC48DPqglrb+5ZjCdpb0=";
+    hash = "sha256-0VeUT9i3/eEA64XsrpUi3oXyrinEFSJWzsEXrsUly30=";
   };
 
   nativeBuildInputs = [
@@ -41,6 +41,7 @@ buildDunePackage' rec {
   buildInputs = with ocamlPackages; [
     cmdliner
     containers-data
+    decompress
     digestif
     domainslib
     eio_main
