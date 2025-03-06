From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chirp: 0.4.0-unstable-2025-02-20 -> 0.4.0-unstable-2025-03-05
Date: Thu, 06 Mar 2025 18:26:56 +0000
Message-ID: <387677.patch.a32e2786a479@nixpkgs.nixlore.dev>
In-Reply-To: <387677@nixpkgs.nixlore.dev>
References: <387677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387677/commits/a32e2786a479e3e826f61b185efa96dc0ffe42f6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/chirp/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ch/chirp/package.nix b/pkgs/by-name/ch/chirp/package.nix
index 7b2baefcc88c..53c18f846388 100644
--- a/pkgs/by-name/ch/chirp/package.nix
+++ b/pkgs/by-name/ch/chirp/package.nix
@@ -11,14 +11,14 @@
 
 python3Packages.buildPythonApplication {
   pname = "chirp";
-  version = "0.4.0-unstable-2025-02-20";
+  version = "0.4.0-unstable-2025-03-05";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "kk7ds";
     repo = "chirp";
-    rev = "0d84388e6c7399d4468016483dd5eb846dece8b0";
-    hash = "sha256-RyIf1yaV08aLPsukQ5Ntsc5vPsZu5Iwo1oYhL+Kqevs=";
+    rev = "3e663d36f96aef03a58cab81d32122ca14a59343";
+    hash = "sha256-ODb+Q1Q+7XF/mX1GY2qItY4OOigguTFF+53vnaO5Ap0=";
   };
 
   nativeBuildInputs = [
