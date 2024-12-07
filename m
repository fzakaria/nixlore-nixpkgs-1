From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnat14Packages.gnatcoll-sql: 24.0.0 -> 25.0.0
Date: Sat, 07 Dec 2024 00:43:52 +0000
Message-ID: <362636.patch.a0a9d51dbccf@nixpkgs.nixlore.dev>
In-Reply-To: <362636@nixpkgs.nixlore.dev>
References: <362636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362636/commits/a0a9d51dbccfbc8bc88b98594696811bb9c539bc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ada-modules/gnatcoll/db.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ada-modules/gnatcoll/db.nix b/pkgs/development/ada-modules/gnatcoll/db.nix
index 017a51e2fb75..b637825b9970 100644
--- a/pkgs/development/ada-modules/gnatcoll/db.nix
+++ b/pkgs/development/ada-modules/gnatcoll/db.nix
@@ -54,13 +54,13 @@ stdenv.mkDerivation rec {
     if onlyExecutable
     then builtins.replaceStrings [ "_" ] [ "-" ] component
     else "gnatcoll-${component}";
-  version = "24.0.0";
+  version = "25.0.0";
 
   src = fetchFromGitHub {
     owner = "AdaCore";
     repo = "gnatcoll-db";
     rev = "v${version}";
-    sha256 = "0jq76s4s7q2x93jh8la6r0i3jkpvgsfj12vbbaqabh410xccyr3p";
+    sha256 = "sha256-4y/rWB53sUmBd4tuNhlRYKzwaGSFInN2KhASpUCMZWA=";
   };
 
   # Link executables dynamically unless specified by the platform,
