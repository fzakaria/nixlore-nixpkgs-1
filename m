From: "mksafavi" <mksafavi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] oversteer: 0.8.1 -> 0.8.3
Date: Sat, 07 Dec 2024 21:22:56 +0000
Message-ID: <362937.patch.65d9dd4c43e8@nixpkgs.nixlore.dev>
In-Reply-To: <362937@nixpkgs.nixlore.dev>
References: <362937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362937/commits/65d9dd4c43e8a781de146468995ce4747829e84b
X-GitHub-Login: mksafavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ov/oversteer/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ov/oversteer/package.nix b/pkgs/by-name/ov/oversteer/package.nix
index 6618d154cdda..3eb17719b35d 100644
--- a/pkgs/by-name/ov/oversteer/package.nix
+++ b/pkgs/by-name/ov/oversteer/package.nix
@@ -14,7 +14,7 @@ let
       pygobject3
     ]);
 
-  version = "0.8.1";
+  version = "0.8.3";
 in stdenv.mkDerivation {
   inherit version;
 
@@ -23,8 +23,8 @@ in stdenv.mkDerivation {
   src = fetchFromGitHub {
     owner = "berarma";
     repo = "oversteer";
-    rev = version;
-    sha256 = "sha256-J23fgEDkfZMjVEYHaSPbU9zh5CQFjPmqMsm09VybBv8=";
+    rev = "v${version}";
+    sha256 = "sha256-X58U7lFH53nCaXnE7uXgV7aea6qntNfH5TIt68xSefY=";
   };
 
   buildInputs = [ bash gtk3 ];
