From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vrpn: 07.35 -> 07.36
Date: Wed, 09 Jul 2025 13:38:40 +0000
Message-ID: <423784.patch.031d34fdaac9@nixpkgs.nixlore.dev>
In-Reply-To: <423784@nixpkgs.nixlore.dev>
References: <423784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423784/commits/031d34fdaac9620806b4b10d04c92cb508975a0c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vr/vrpn/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/vr/vrpn/package.nix b/pkgs/by-name/vr/vrpn/package.nix
index 18b4013ce58d..44ba9f09ee6e 100644
--- a/pkgs/by-name/vr/vrpn/package.nix
+++ b/pkgs/by-name/vr/vrpn/package.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation rec {
   pname = "vrpn";
-  version = "07.35";
+  version = "07.36";
 
   src = fetchFromGitHub {
     owner = "vrpn";
     repo = "vrpn";
     rev = "version_${version}";
-    hash = "sha256-vvlwhm5XHWD4Nh1hwY427pe36RQaqTDJiEtkCxHeCig=";
+    hash = "sha256-eXmj9Wqm+ytsnypC+MrOLnJg9zlri5y0puavamZqFmY=";
   };
 
   nativeBuildInputs = [
