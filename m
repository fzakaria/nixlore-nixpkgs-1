From: "fleaz" <mail@felixbreidenstein.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] r53-ddns: 1.1.0 -> 1.3.0
Date: Wed, 07 May 2025 20:25:38 +0000
Message-ID: <405048.patch.cf4781291c75@nixpkgs.nixlore.dev>
In-Reply-To: <405048@nixpkgs.nixlore.dev>
References: <405048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405048/commits/cf4781291c75a6c0df6da51cef68969ae8101842
X-GitHub-Login: fleaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/r5/r53-ddns/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/r5/r53-ddns/package.nix b/pkgs/by-name/r5/r53-ddns/package.nix
index 548f5c062886..7689d1b02417 100644
--- a/pkgs/by-name/r5/r53-ddns/package.nix
+++ b/pkgs/by-name/r5/r53-ddns/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule rec {
   pname = "r53-ddns";
-  version = "1.1.0";
+  version = "1.3.0";
 
   src = fetchFromGitHub {
     owner = "fleaz";
     repo = "r53-ddns";
     rev = "v${version}";
-    sha256 = "sha256-KJAPhSGaC3upWLfo2eeSD3Vit9Blmbol7s8y3f849N4=";
+    sha256 = "sha256-+vJrcRxckAISYjab6kVT2mpChra1D3NflOqNWCch15I=";
   };
 
-  vendorHash = "sha256-KkyMd94cejWkgg/RJudy1lm/M3lsEJXFGqVTzGIX3qM=";
+  vendorHash = "sha256-ImV/jxCYIWObN+jCSbXhuzR4TuRc/EgQ8SIV6x+wEpA=";
 
   meta = with lib; {
     license = licenses.mit;
