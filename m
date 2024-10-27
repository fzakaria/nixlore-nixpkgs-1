From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] klipper: 0.12.0-unstable-2024-10-01 -> 0.12.0-unstable-2024-10-26
Date: Sun, 27 Oct 2024 05:54:57 +0000
Message-ID: <351572.patch.5203ba0cbb6b@nixpkgs.nixlore.dev>
In-Reply-To: <351572@nixpkgs.nixlore.dev>
References: <351572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351572/commits/5203ba0cbb6bdac94314d2f4d49ac715142a0ff9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/klipper/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/klipper/default.nix b/pkgs/servers/klipper/default.nix
index 41f6ed04640e..30bf9464955c 100644
--- a/pkgs/servers/klipper/default.nix
+++ b/pkgs/servers/klipper/default.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation rec {
   pname = "klipper";
-  version = "0.12.0-unstable-2024-10-01";
+  version = "0.12.0-unstable-2024-10-26";
 
   src = fetchFromGitHub {
     owner = "KevinOConnor";
     repo = "klipper";
-    rev = "96cceed23efc7a3759ecfba0a228cdcb4d5244d3";
-    sha256 = "sha256-rnbCtOlODPnpb5o6hG8QBdZnsmO8H5NhUeHkYIVYKoA=";
+    rev = "31fe50ffa387ed4a45950c1043a3b214a9d554dd";
+    sha256 = "sha256-szGAQ5ttT1Y0q3pf6m9xNHreNjdmdWU8k0hwcT/6MDA=";
   };
 
   sourceRoot = "${src.name}/klippy";
