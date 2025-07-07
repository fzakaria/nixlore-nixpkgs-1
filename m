From: "Stefan Majewsky" <majewsky@gmx.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] portunus: 2.1.2 -> 2.1.4
Date: Mon, 07 Jul 2025 14:38:17 +0000
Message-ID: <423227.patch.fc70d1bea15b@nixpkgs.nixlore.dev>
In-Reply-To: <423227@nixpkgs.nixlore.dev>
References: <423227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423227/commits/fc70d1bea15b5d51ac70dbf35c85ca0c1076a37b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit a94b4d0cdce39115ebe37ffe164c32f572a6e8f5)
---
 pkgs/by-name/po/portunus/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/po/portunus/package.nix b/pkgs/by-name/po/portunus/package.nix
index 933b286da5b7..45e937abfbbb 100644
--- a/pkgs/by-name/po/portunus/package.nix
+++ b/pkgs/by-name/po/portunus/package.nix
@@ -8,13 +8,13 @@
 
 buildGoModule rec {
   pname = "portunus";
-  version = "2.1.2";
+  version = "2.1.4";
 
   src = fetchFromGitHub {
     owner = "majewsky";
     repo = "portunus";
     rev = "v${version}";
-    sha256 = "sha256-nLFwfH1K6vsgNATwAxyq/q6HTtfLK8gsQhei7eJ86Kc=";
+    sha256 = "sha256-xZb2+IIZkZd/yGr0+FK7Bi3sZpPMfGz/QmUKn/clrwE=";
   };
 
   buildInputs = [ libxcrypt ];
