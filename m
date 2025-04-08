From: "Mateusz Kubica" <mateusz.kubica@wavephotonics.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mpb: update to 1.12.0
Date: Tue, 08 Apr 2025 10:14:52 +0000
Message-ID: <397054.patch.27c4ea4ddc38@nixpkgs.nixlore.dev>
In-Reply-To: <397054@nixpkgs.nixlore.dev>
References: <397054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397054/commits/27c4ea4ddc382f68990a17d0412e592ed9561030
X-GitHub-Login: sheevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mp/mpb/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mp/mpb/package.nix b/pkgs/by-name/mp/mpb/package.nix
index 0a2a79e61f27..4d09844c386e 100644
--- a/pkgs/by-name/mp/mpb/package.nix
+++ b/pkgs/by-name/mp/mpb/package.nix
@@ -19,13 +19,13 @@ assert !lapack.isILP64;
 
 stdenv.mkDerivation rec {
   pname = "mpb";
-  version = "1.11.1";
+  version = "1.12.0";
 
   src = fetchFromGitHub {
     owner = "NanoComp";
     repo = "mpb";
     tag = "v${version}";
-    hash = "sha256-+2cMjZSGdfngtGoAeZRPRPBDvflTEIOWO8Se0W6jv9k=";
+    hash = "sha256-naxVKD7pxefb/ht5Pa4e/T9eDzlZ0raNYPSvKNaZUn8=";
   };
 
   nativeBuildInputs = [
