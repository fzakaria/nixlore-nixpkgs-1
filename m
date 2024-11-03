From: "G6KG" <g66ktvhome@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] Format default.nix for sublist3r package
Date: Sun, 03 Nov 2024 13:42:25 +0000
Message-ID: <353380.patch.19e3d2492d22@nixpkgs.nixlore.dev>
In-Reply-To: <353380@nixpkgs.nixlore.dev>
References: <353380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353380/commits/19e3d2492d228ddebd70768347b72f1453fee0d5
X-GitHub-Login: PNP-MA
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/sublist3r/default.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/networking/sublist3r/default.nix b/pkgs/tools/networking/sublist3r/default.nix
index d11eb5553efb..77d5afcc4ebf 100644
--- a/pkgs/tools/networking/sublist3r/default.nix
+++ b/pkgs/tools/networking/sublist3r/default.nix
@@ -2,13 +2,14 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "sublist3r";
-  version = "1.1.0";  # Replace with the latest version or tag if necessary
+  version = "1.1.0"; # Replace with the latest version or tag if necessary
 
   src = fetchFromGitHub {
     owner = "aboul3la";
     repo = "Sublist3r";
-    rev = "master";  # You can also use a specific commit or tag here
-    sha256 = "0iz94bqsx6v4jj68h4673hq5z1ymlbcjrm8ybnb0w7q863gdpfcy";  # Updated with actual hash
+    rev = "master"; # You can also use a specific commit or tag here
+    sha256 =
+      "0iz94bqsx6v4jj68h4673hq5z1ymlbcjrm8ybnb0w7q863gdpfcy"; # Updated with actual hash
   };
 
   propagatedBuildInputs = with python3Packages; [ requests dnspython ];
@@ -16,7 +17,7 @@ python3Packages.buildPythonApplication rec {
   meta = with lib; {
     description = "Fast subdomains enumeration tool for penetration testers";
     license = licenses.gpl3Plus;
-    maintainers = [ maintainers.PNP-MA];  # Replace with your GitHub username
+    maintainers = [ maintainers.PNP-MA ]; # Replace with your GitHub username
     platforms = platforms.all;
   };
 }
