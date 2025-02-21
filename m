From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] picom-pijulius: 8.2-unstable-2024-12-05 -> 8.2-unstable-2025-02-19
Date: Fri, 21 Feb 2025 13:09:56 +0000
Message-ID: <383929.patch.868c464b49a3@nixpkgs.nixlore.dev>
In-Reply-To: <383929@nixpkgs.nixlore.dev>
References: <383929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383929/commits/868c464b49a3c54b2bbcd7c6576da6792a4e0dd8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/picom-pijulius/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pi/picom-pijulius/package.nix b/pkgs/by-name/pi/picom-pijulius/package.nix
index ed81f6b28dda..5256243ebf69 100644
--- a/pkgs/by-name/pi/picom-pijulius/package.nix
+++ b/pkgs/by-name/pi/picom-pijulius/package.nix
@@ -8,13 +8,13 @@
 
 picom.overrideAttrs (previousAttrs: {
   pname = "picom-pijulius";
-  version = "8.2-unstable-2024-12-05";
+  version = "8.2-unstable-2025-02-19";
 
   src = fetchFromGitHub {
     owner = "pijulius";
     repo = "picom";
-    rev = "9b7d7bdaee0c697f416e3d6b41f1453aeaa07c78";
-    hash = "sha256-9HCtbRwDrjB/i89O5igPdyxHo8AKiznltrjTdBjenlk=";
+    rev = "48022df5d237170091a6912db4309026e23b162b";
+    hash = "sha256-cy8+xT0rOgR/wepqDXiZc6zk0VDC+elfLmUPHIxtOzU=";
   };
 
   dontVersionCheck = true;
