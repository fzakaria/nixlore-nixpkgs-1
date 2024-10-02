From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] klipper: 0.12.0-unstable-2024-09-22 -> 0.12.0-unstable-2024-10-01
Date: Wed, 02 Oct 2024 02:27:43 +0000
Message-ID: <345817.patch.2b699c57fbac@nixpkgs.nixlore.dev>
In-Reply-To: <345817@nixpkgs.nixlore.dev>
References: <345817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345817/commits/2b699c57fbac2de6447ab833dda19ab6b95dc71d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/klipper/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/klipper/default.nix b/pkgs/servers/klipper/default.nix
index 297cffb365ce..41f6ed04640e 100644
--- a/pkgs/servers/klipper/default.nix
+++ b/pkgs/servers/klipper/default.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation rec {
   pname = "klipper";
-  version = "0.12.0-unstable-2024-09-22";
+  version = "0.12.0-unstable-2024-10-01";
 
   src = fetchFromGitHub {
     owner = "KevinOConnor";
     repo = "klipper";
-    rev = "9426485bb6c3855b117e05b1927e0b7c1937e0a9";
-    sha256 = "sha256-ACSK2G6byCx6TTHjGM0wf/tBzKI70DCywtEQbLe9e4w=";
+    rev = "96cceed23efc7a3759ecfba0a228cdcb4d5244d3";
+    sha256 = "sha256-rnbCtOlODPnpb5o6hG8QBdZnsmO8H5NhUeHkYIVYKoA=";
   };
 
   sourceRoot = "${src.name}/klippy";
