From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gmt: 6.4.0 -> 6.5.0
Date: Sun, 07 Jan 2024 14:17:48 +0000
Message-ID: <279379.patch.8771254bb2ca@nixpkgs.nixlore.dev>
In-Reply-To: <279379@nixpkgs.nixlore.dev>
References: <279379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279379/commits/8771254bb2ca304bb6f502abfb1aeb2e2bc8289d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/gis/gmt/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/gis/gmt/default.nix b/pkgs/applications/gis/gmt/default.nix
index 3cc04e374440..7c670e897df6 100644
--- a/pkgs/applications/gis/gmt/default.nix
+++ b/pkgs/applications/gis/gmt/default.nix
@@ -9,10 +9,10 @@
 
 stdenv.mkDerivation rec {
   pname = "gmt";
-  version = "6.4.0";
+  version = "6.5.0";
   src = fetchurl {
     url = "https://github.com/GenericMappingTools/gmt/releases/download/${version}/gmt-${version}-src.tar.gz";
-    sha256 = "sha256-0mfAx9b7MMnqfgKe8n2tsm/9e5LLS0cD+aO6Do85Ohs=";
+    sha256 = "sha256-sX4WX9bIWusKKBcAvYlSKvjCZ2ote9tRprJC+p8Xeck=";
   };
 
   nativeBuildInputs = [ cmake ];
