From: "jegp" <jens@jepedersen.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] morgen: 3.5.9 -> 3.6.2
Date: Wed, 04 Dec 2024 16:07:37 +0000
Message-ID: <361802.patch.fd2ddb593d2c@nixpkgs.nixlore.dev>
In-Reply-To: <361802@nixpkgs.nixlore.dev>
References: <361802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361802/commits/fd2ddb593d2c4ce340adc5ef9e2d8968451850aa
X-GitHub-Login: Jegp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/office/morgen/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/office/morgen/default.nix b/pkgs/applications/office/morgen/default.nix
index 88fd18abde0d..8ec4d155f8b8 100644
--- a/pkgs/applications/office/morgen/default.nix
+++ b/pkgs/applications/office/morgen/default.nix
@@ -3,12 +3,12 @@
 
 stdenv.mkDerivation rec {
   pname = "morgen";
-  version = "3.5.9";
+  version = "3.6.2";
 
   src = fetchurl {
     name = "morgen-${version}.deb";
     url = "https://dl.todesktop.com/210203cqcj00tw1/versions/${version}/linux/deb";
-    hash = "sha256-ZKlj/QuQnrqQepsJY6KCROC2fXK/4Py5tmI/FVnRi9w=";
+    hash = "sha256-dDf8PwM8siX93m0P6no8vnpXMMw1GU81LomrPhBvJ/M=";
   };
 
   nativeBuildInputs = [
