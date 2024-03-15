From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] digikam: 8.2.0 -> 8.3.0
Date: Fri, 15 Mar 2024 12:59:43 +0000
Message-ID: <296140.patch.10c6654f7e8d@nixpkgs.nixlore.dev>
In-Reply-To: <296140@nixpkgs.nixlore.dev>
References: <296140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296140/commits/10c6654f7e8d515fdffc812087461c4933cf33a2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/di/digikam/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/di/digikam/package.nix b/pkgs/by-name/di/digikam/package.nix
index 01659a65173e..4cb9b751c896 100644
--- a/pkgs/by-name/di/digikam/package.nix
+++ b/pkgs/by-name/di/digikam/package.nix
@@ -37,11 +37,11 @@
 
 stdenv.mkDerivation rec {
   pname   = "digikam";
-  version = "8.2.0";
+  version = "8.3.0";
 
   src = fetchurl {
     url = "mirror://kde/stable/${pname}/${version}/digiKam-${version}.tar.xz";
-    hash = "sha256-L3/LVZsSPtnsrlpa729FYO7l9JIG2dF0beyatsj7OL8=";
+    hash = "sha256-dBB6K/+Ddc3e942gVmKvT6lResq/oM9TaSoqM4qL8XM=";
   };
 
   strictDeps = true;
