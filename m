From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] picard-tools: 3.3.0 -> 3.4.0
Date: Sun, 13 Apr 2025 19:37:32 +0000
Message-ID: <398430.patch.0761f8491eb7@nixpkgs.nixlore.dev>
In-Reply-To: <398430@nixpkgs.nixlore.dev>
References: <398430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398430/commits/0761f8491eb7c892043cbe84ec1ac13a7967cedd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/picard-tools/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pi/picard-tools/package.nix b/pkgs/by-name/pi/picard-tools/package.nix
index a73167fe8a94..f5ddc9f38205 100644
--- a/pkgs/by-name/pi/picard-tools/package.nix
+++ b/pkgs/by-name/pi/picard-tools/package.nix
@@ -8,11 +8,11 @@
 
 stdenv.mkDerivation rec {
   pname = "picard-tools";
-  version = "3.3.0";
+  version = "3.4.0";
 
   src = fetchurl {
     url = "https://github.com/broadinstitute/picard/releases/download/${version}/picard.jar";
-    sha256 = "sha256-WIGadmBka3SzTigvXU0hyNuuoi3e/5bjJYdV2voPhtw=";
+    sha256 = "sha256-52EowoOIn8WDyd6jOjt0SJdMBn0QLJ41vhUmQtTV+QE=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
