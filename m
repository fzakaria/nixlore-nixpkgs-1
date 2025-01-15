From: "Mark Cohen" <git@mail.mpc.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] peru: 1.2.0 -> 1.3.3
Date: Wed, 15 Jan 2025 08:14:01 +0000
Message-ID: <373970.patch.a979c7856f40@nixpkgs.nixlore.dev>
In-Reply-To: <373970@nixpkgs.nixlore.dev>
References: <373970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373970/commits/a979c7856f40f60ad7764eeb196d67facbe4e14f
X-GitHub-Login: mpcsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pe/peru/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pe/peru/package.nix b/pkgs/by-name/pe/peru/package.nix
index 67e9b0a0688f..41e31401f4df 100644
--- a/pkgs/by-name/pe/peru/package.nix
+++ b/pkgs/by-name/pe/peru/package.nix
@@ -6,7 +6,7 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "peru";
-  version = "1.2.0";
+  version = "1.3.3";
 
   disabled = python3Packages.pythonOlder "3.5";
 
@@ -14,7 +14,7 @@ python3Packages.buildPythonApplication rec {
     owner = "buildinspace";
     repo = "peru";
     rev = version;
-    sha256 = "0p4j51m89glx12cd65lcnbwpvin0v49wkhrx06755skr7v37pm2a";
+    sha256 = "FCyR14jcFjI6epoFPNVyFZ4k1URZ1NraX1+ajVcCQ2A=";
   };
 
   propagatedBuildInputs = with python3Packages; [
