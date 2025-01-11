From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxhw-edid-fetcher: 0-unstable-2023-05-08 -> 0-unstable-2025-01-06
Date: Sat, 11 Jan 2025 00:02:03 +0000
Message-ID: <372791.patch.44c336092589@nixpkgs.nixlore.dev>
In-Reply-To: <372791@nixpkgs.nixlore.dev>
References: <372791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372791/commits/44c33609258963b0b697d8095941adbb902dc02b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/linuxhw-edid-fetcher/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/linuxhw-edid-fetcher/package.nix b/pkgs/by-name/li/linuxhw-edid-fetcher/package.nix
index dcf6c0908e71..47ed98ddba28 100644
--- a/pkgs/by-name/li/linuxhw-edid-fetcher/package.nix
+++ b/pkgs/by-name/li/linuxhw-edid-fetcher/package.nix
@@ -21,13 +21,13 @@
 #     "${edids}/lib/firmware/edid/PG278Q_2014.bin";
 stdenv.mkDerivation rec {
   pname = "linuxhw-edid-fetcher";
-  version = "0-unstable-2023-05-08";
+  version = "0-unstable-2025-01-06";
 
   src = fetchFromGitHub {
     owner = "linuxhw";
     repo = "EDID";
-    rev = "98bc7d6e2c0eaad61346a8bf877b562fee16efc3";
-    hash = "sha256-+Vz5GU2gGv4QlKO4A6BlKSETxE5GAcehKZL7SEbglGE=";
+    rev = "cc83e52221a9a6d98632f00b54be64fd0bee0394";
+    hash = "sha256-qwTHQOEeFG7SOM2JG9mNpJEoPI8M7GHuwYPWWfU/ID4=";
   };
 
   fetch = lib.getExe (writeShellApplication {
