From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lomiri.lomiri-sounds: 22.02 -> 25.01
Date: Tue, 14 Jan 2025 10:32:07 +0000
Message-ID: <373696.patch.491cbe116831@nixpkgs.nixlore.dev>
In-Reply-To: <373696@nixpkgs.nixlore.dev>
References: <373696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373696/commits/491cbe116831ca6a46e797a3b4b9f7a5bfc94c20
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/lomiri/data/lomiri-sounds/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/desktops/lomiri/data/lomiri-sounds/default.nix b/pkgs/desktops/lomiri/data/lomiri-sounds/default.nix
index 37cdf3a4a1d1..e940bb1c03e6 100644
--- a/pkgs/desktops/lomiri/data/lomiri-sounds/default.nix
+++ b/pkgs/desktops/lomiri/data/lomiri-sounds/default.nix
@@ -9,13 +9,13 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "lomiri-sounds";
-  version = "22.02";
+  version = "25.01";
 
   src = fetchFromGitLab {
     owner = "ubports";
     repo = "development/core/lomiri-sounds";
     rev = finalAttrs.version;
-    hash = "sha256-t9JYxrJ5ICslxidHmbD1wa6n7XZMf2a+PgMLcwgsDvU=";
+    hash = "sha256-j4OUwE1z++rLsg5y2YvZktFQfOys3QjoE8Ravd1JFVA=";
   };
 
   postPatch = ''
