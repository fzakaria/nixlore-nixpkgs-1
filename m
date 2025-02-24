From: "Josh Mast" <josh@mast.zone>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] ncpamixer: 1.3.7 -> 1.3.9
Date: Mon, 24 Feb 2025 00:51:55 +0000
Message-ID: <384644.patch.90601c1ce6d8@nixpkgs.nixlore.dev>
In-Reply-To: <384644@nixpkgs.nixlore.dev>
References: <384644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384644/commits/90601c1ce6d8cbef3ae30eb771831a13ee9dc75e
X-GitHub-Login: kaiju
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nc/ncpamixer/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/nc/ncpamixer/package.nix b/pkgs/by-name/nc/ncpamixer/package.nix
index b519d5585e95..6933ec33de93 100644
--- a/pkgs/by-name/nc/ncpamixer/package.nix
+++ b/pkgs/by-name/nc/ncpamixer/package.nix
@@ -12,13 +12,13 @@
 
 stdenv.mkDerivation rec {
   pname = "ncpamixer";
-  version = "1.3.7";
+  version = "1.3.9";
 
   src = fetchFromGitHub {
     owner = "fulhax";
     repo = "ncpamixer";
     rev = version;
-    sha256 = "sha256-GJ2zSIxSnL53nFZ2aeGlVI7i4APt+aALVEhNP5RkpMc=";
+    sha256 = "sha256-uafjAaXtn97NNmRPxeHmbAaMeHIR/nrQKsTqDX5NRGU=";
   };
 
   patches = [
