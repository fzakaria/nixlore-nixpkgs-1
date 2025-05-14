From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] edl: 3.52.1-unstable-2025-04-16 -> 3.52.1-unstable-2025-05-05
Date: Wed, 14 May 2025 17:18:26 +0000
Message-ID: <407076.patch.bd9e669d49a2@nixpkgs.nixlore.dev>
In-Reply-To: <407076@nixpkgs.nixlore.dev>
References: <407076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407076/commits/bd9e669d49a2de16f4065715f05713dda585c605
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ed/edl/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ed/edl/package.nix b/pkgs/by-name/ed/edl/package.nix
index b516f8b19f31..1c1c2f10a31f 100644
--- a/pkgs/by-name/ed/edl/package.nix
+++ b/pkgs/by-name/ed/edl/package.nix
@@ -8,14 +8,14 @@
 
 python3Packages.buildPythonPackage {
   pname = "edl";
-  version = "3.52.1-unstable-2025-04-16";
+  version = "3.52.1-unstable-2025-05-05";
 
   src = fetchFromGitHub {
     owner = "bkerler";
     repo = "edl";
-    rev = "3adab1652cdac05cb567646dda94ea06a14f8961";
+    rev = "407f1a98572cd41bfb9fbda3c15db854d42a54f6";
     fetchSubmodules = true;
-    hash = "sha256-fhbZ0KZLE4jdTjvlZNKlXgE0kta7YXWsG7xkIznchGU=";
+    hash = "sha256-KISUWlQxblNMaBoL+cckgEBAIJUgBXBNr1w1Z2kVIIc=";
   };
 
   propagatedBuildInputs = with python3Packages; [
