From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clearlooks-phenix: 7.0.1 -> 7.1
Date: Thu, 15 May 2025 06:56:18 +0000
Message-ID: <407266.patch.8558cb783c80@nixpkgs.nixlore.dev>
In-Reply-To: <407266@nixpkgs.nixlore.dev>
References: <407266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407266/commits/8558cb783c80f3a39ec99756d5033a7f22c8ebb2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/clearlooks-phenix/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cl/clearlooks-phenix/package.nix b/pkgs/by-name/cl/clearlooks-phenix/package.nix
index 9b5ff579e706..966616e2a36f 100644
--- a/pkgs/by-name/cl/clearlooks-phenix/package.nix
+++ b/pkgs/by-name/cl/clearlooks-phenix/package.nix
@@ -5,12 +5,12 @@
 }:
 
 stdenv.mkDerivation rec {
-  version = "7.0.1";
+  version = "7.1";
   pname = "clearlooks-phenix";
 
   src = fetchzip {
     url = "https://github.com/jpfleury/clearlooks-phenix/archive/${version}.tar.gz";
-    sha256 = "1b6y4l3rf3c5r4v72fyj3ppvnvw13kvr2a1dyl63ni1jxnlk50kd";
+    sha256 = "sha256-UJgKPoNcpBkIxITAIn3INsANJn/hD8l9NCr/entbZx8=";
   };
 
   dontBuild = true;
