From: "Gilles Ramstein" <gilles.ramstein@neuronomics.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Point to official TA-Lib github repo
Date: Thu, 15 Feb 2024 15:28:26 +0000
Message-ID: <289077.patch.0dd944f9a9fd@nixpkgs.nixlore.dev>
In-Reply-To: <289077@nixpkgs.nixlore.dev>
References: <289077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289077/commits/0dd944f9a9fd28a92f90041d1cccb6ec21714635
X-GitHub-Login: GillesRamstein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/ta-lib/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/ta-lib/default.nix b/pkgs/development/libraries/ta-lib/default.nix
index ea5ec66cf169..df758f5a39f1 100644
--- a/pkgs/development/libraries/ta-lib/default.nix
+++ b/pkgs/development/libraries/ta-lib/default.nix
@@ -4,10 +4,10 @@ stdenv.mkDerivation rec {
   pname = "ta-lib";
   version = "0.4.0";
   src = fetchFromGitHub {
-    owner = "rafa-dot-el";
-    repo = "talib";
+    owner = "TA-Lib";
+    repo = "ta-lib";
     rev = version;
-    sha256 = "sha256-bIzN8f9ZiOLaVzGAXcZUHUh/v9z1U+zY+MnyjJr1lSw=";
+    sha256 = "";
   };
 
   nativeBuildInputs = [ pkg-config autoreconfHook ];
