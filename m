From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] klipper: 0.12.0-unstable-2024-10-26 -> 0.12.0-unstable-2025-02-02
Date: Tue, 10 Dec 2024 05:56:28 +0000
Message-ID: <363832.patch.59b943c1328c@nixpkgs.nixlore.dev>
In-Reply-To: <363832@nixpkgs.nixlore.dev>
References: <363832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363832/commits/59b943c1328c48913b7168af64a51ea98fd94225
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/klipper/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/klipper/default.nix b/pkgs/servers/klipper/default.nix
index 30bf9464955c..eff8d9f90208 100644
--- a/pkgs/servers/klipper/default.nix
+++ b/pkgs/servers/klipper/default.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation rec {
   pname = "klipper";
-  version = "0.12.0-unstable-2024-10-26";
+  version = "0.12.0-unstable-2025-02-02";
 
   src = fetchFromGitHub {
     owner = "KevinOConnor";
     repo = "klipper";
-    rev = "31fe50ffa387ed4a45950c1043a3b214a9d554dd";
-    sha256 = "sha256-szGAQ5ttT1Y0q3pf6m9xNHreNjdmdWU8k0hwcT/6MDA=";
+    rev = "01b0e98ab21d505abcc5be83cca2b4ae1d0651eb";
+    sha256 = "sha256-p3p7GV6Y+zY7tb08e1vvAqo1Xn3UE4Ma6mCchIqC9/o=";
   };
 
   sourceRoot = "${src.name}/klippy";
