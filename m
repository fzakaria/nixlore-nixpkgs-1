From: "randomtechguy" <50642148+Rose-David@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] inav-configurator: 5.1.0 -> 7.1.0
Date: Thu, 09 May 2024 19:19:02 +0000
Message-ID: <310412.patch.4629397d8006@nixpkgs.nixlore.dev>
In-Reply-To: <310412@nixpkgs.nixlore.dev>
References: <310412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310412/commits/4629397d8006821dc6fe452e423e57782a5982fe
X-GitHub-Login: teknolog1k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed incorrect sha256 hash
---
 .../science/robotics/inav-configurator/default.nix            | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/science/robotics/inav-configurator/default.nix b/pkgs/applications/science/robotics/inav-configurator/default.nix
index 1a6f5951ed34..0c1ae25d9439 100644
--- a/pkgs/applications/science/robotics/inav-configurator/default.nix
+++ b/pkgs/applications/science/robotics/inav-configurator/default.nix
@@ -2,11 +2,11 @@
 
 stdenv.mkDerivation rec {
   pname = "inav-configurator";
-  version = "5.1.0";
+  version = "7.1.0";
 
   src = fetchurl {
     url = "https://github.com/iNavFlight/inav-configurator/releases/download/${version}/INAV-Configurator_linux64_${version}.tar.gz";
-    sha256 = "sha256-ZvZxQICa5fnJBTx0aW/hqQCuhQW9MkcVa2sOjPYaPXM=";
+    sha256 = "sha256-BkFD6Fftzo+Jh809vHdlRjEYK2c3qj+2f2od7aH/y3w=";
   };
 
   icon = fetchurl {
