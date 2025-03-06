From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] picom-pijulius: 8.2-unstable-2025-02-19 -> 8.2-unstable-2025-03-01
Date: Thu, 06 Mar 2025 17:31:51 +0000
Message-ID: <387660.patch.024dedc8d177@nixpkgs.nixlore.dev>
In-Reply-To: <387660@nixpkgs.nixlore.dev>
References: <387660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387660/commits/024dedc8d17756dccc151760e0a904c19509ad7e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/picom-pijulius/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pi/picom-pijulius/package.nix b/pkgs/by-name/pi/picom-pijulius/package.nix
index 5256243ebf69..85a599d2b31b 100644
--- a/pkgs/by-name/pi/picom-pijulius/package.nix
+++ b/pkgs/by-name/pi/picom-pijulius/package.nix
@@ -8,13 +8,13 @@
 
 picom.overrideAttrs (previousAttrs: {
   pname = "picom-pijulius";
-  version = "8.2-unstable-2025-02-19";
+  version = "8.2-unstable-2025-03-01";
 
   src = fetchFromGitHub {
     owner = "pijulius";
     repo = "picom";
-    rev = "48022df5d237170091a6912db4309026e23b162b";
-    hash = "sha256-cy8+xT0rOgR/wepqDXiZc6zk0VDC+elfLmUPHIxtOzU=";
+    rev = "e9834631b85da58d1f9cb258a0e020eedda58100";
+    hash = "sha256-HvQdFAmoROZpiqDgrbn3L2ozAmsPibEB4Wy/cTtjMHc=";
   };
 
   dontVersionCheck = true;
