From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bunbun: 1.3.0 -> 1.4.0
Date: Thu, 22 Aug 2024 00:32:17 +0000
Message-ID: <336433.patch.bbe5e49e8dfb@nixpkgs.nixlore.dev>
In-Reply-To: <336433@nixpkgs.nixlore.dev>
References: <336433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336433/commits/bbe5e49e8dfbc43ea60a896444f7071e57cb2b32
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bu/bunbun/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/bu/bunbun/package.nix b/pkgs/by-name/bu/bunbun/package.nix
index e9de0cc5e295..c69a1865bd6b 100644
--- a/pkgs/by-name/bu/bunbun/package.nix
+++ b/pkgs/by-name/bu/bunbun/package.nix
@@ -7,16 +7,16 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "bunbun";
-  version = "1.3.0";
+  version = "1.4.0";
 
   src = fetchFromGitHub {
     owner = "devraza";
     repo = "bunbun";
     rev = "refs/tags/v${version}";
-    hash = "sha256-jqokKvJYu/xHJHJVuNlTns3cYPLx1osbRUrCpVTCJZ0=";
+    hash = "sha256-Cvg3zT2RFyqhzwkKs0bi/2Q7HlX7rirGJrFDDmmVQU4=";
   };
 
-  cargoHash = "sha256-dWZ5aNaHyTkEmkn88Dx5nCnGyiBmpJ6p5iYC7xj/mBw=";
+  cargoHash = "sha256-dpMiOzstQCKwOquZQuqCT1JaiK9gsPMSx+ICWezoRxI=";
 
   buildInputs = lib.optionals stdenv.isDarwin [
     darwin.apple_sdk.frameworks.CoreFoundation
