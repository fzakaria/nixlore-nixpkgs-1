From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sbt-extras: 2024-11-06 -> 2025-03-08
Date: Tue, 18 Mar 2025 04:00:37 +0000
Message-ID: <390852.patch.8d34d6fb0059@nixpkgs.nixlore.dev>
In-Reply-To: <390852@nixpkgs.nixlore.dev>
References: <390852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390852/commits/8d34d6fb0059d2e95d91a7273e9478ea7a0e9d7e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sb/sbt-extras/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sb/sbt-extras/package.nix b/pkgs/by-name/sb/sbt-extras/package.nix
index a3e052c16e93..454582b04789 100644
--- a/pkgs/by-name/sb/sbt-extras/package.nix
+++ b/pkgs/by-name/sb/sbt-extras/package.nix
@@ -18,14 +18,14 @@
 
 stdenv.mkDerivation rec {
   pname = "sbt-extras";
-  rev = "e16dab993203b611b9592ddae7b8822a68ae16ec";
-  version = "2024-11-06";
+  rev = "0282f6f856be680c91184d8a4b2b8698da84fae3";
+  version = "2025-03-08";
 
   src = fetchFromGitHub {
     owner = "paulp";
     repo = "sbt-extras";
     inherit rev;
-    sha256 = "Z9bN+gmWiomWnp94pMXf5+Bksl6OejIPbYUGfVrDxJQ=";
+    sha256 = "nZnrs+oODq+8KZ73JrWDptC0KLLHAGY1SdtRi4zEQ58=";
   };
 
   dontBuild = true;
