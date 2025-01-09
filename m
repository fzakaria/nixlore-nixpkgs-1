From: "Mutsuha Asada" <me@momee.mt>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] satysfi: 0.0.10 -> 0.0.11 https://github.com/gfngfn/SATySFi/releases/tag/v0.0.11
Date: Thu, 09 Jan 2025 08:44:19 +0000
Message-ID: <372315.patch.3195e4ccf6c8@nixpkgs.nixlore.dev>
In-Reply-To: <372315@nixpkgs.nixlore.dev>
References: <372315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372315/commits/3195e4ccf6c81c048321d828dc51b8215e6e4540
X-GitHub-Login: momeemt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sa/satysfi/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sa/satysfi/package.nix b/pkgs/by-name/sa/satysfi/package.nix
index 324008b75e80..b9a67133a986 100644
--- a/pkgs/by-name/sa/satysfi/package.nix
+++ b/pkgs/by-name/sa/satysfi/package.nix
@@ -33,12 +33,12 @@ let
 in
 ocamlPackages.buildDunePackage rec {
   pname = "satysfi";
-  version = "0.0.10";
+  version = "0.0.11";
   src = fetchFromGitHub {
     owner = "gfngfn";
     repo = "SATySFi";
-    rev = "v${version}";
-    hash = "sha256-qgVM7ExsKtzNQkZO+I+rcWLj4LSvKL5uyitH7Jg+ns0=";
+    tag = "v${version}";
+    hash = "sha256-eeeoUVTGId56SQvrmmMc7nwH/blrXgwcw3+0FLbvc34=";
     fetchSubmodules = true;
   };
 
