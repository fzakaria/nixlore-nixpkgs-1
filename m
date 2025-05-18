From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ioquake3: 0-unstable-2025-04-25 -> 0-unstable-2025-05-15
Date: Sun, 18 May 2025 05:57:10 +0000
Message-ID: <408258.patch.50b56ee1a9ff@nixpkgs.nixlore.dev>
In-Reply-To: <408258@nixpkgs.nixlore.dev>
References: <408258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408258/commits/50b56ee1a9ff1fd9330f0af848a695c2e94638c6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/io/ioquake3/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/io/ioquake3/package.nix b/pkgs/by-name/io/ioquake3/package.nix
index 466cb477fe5e..d039a6a5014a 100644
--- a/pkgs/by-name/io/ioquake3/package.nix
+++ b/pkgs/by-name/io/ioquake3/package.nix
@@ -23,13 +23,13 @@
 
 stdenv.mkDerivation {
   pname = "ioquake3";
-  version = "0-unstable-2025-04-25";
+  version = "0-unstable-2025-05-15";
 
   src = fetchFromGitHub {
     owner = "ioquake";
     repo = "ioq3";
-    rev = "10afd421f23876e03535bb1958eae8b76371565d";
-    hash = "sha256-5ByaIjmyndiliU5qnt62mj2CFByVv4M4+d3KBAgysck=";
+    rev = "8d2c2b42a55598d99873203194d13161ec2789c6";
+    hash = "sha256-OszPRlS5NTvajDZhtGw2wa275O8YodkIgiBz3POouYs=";
   };
 
   nativeBuildInputs = [
