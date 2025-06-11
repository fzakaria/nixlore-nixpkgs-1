From: "bndlfm" <firefliesandlightningbugs@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/12] uncommented version and changed it to rev so as not to break winetricks.nix
Date: Wed, 11 Jun 2025 17:29:01 +0000
Message-ID: <415903.patch.86d902f0eed6@nixpkgs.nixlore.dev>
In-Reply-To: <415903@nixpkgs.nixlore.dev>
References: <415903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415903/commits/86d902f0eed610b4c764e61980e2d6ce695449ac
X-GitHub-Login: bndlfm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/emulators/wine/sources.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/emulators/wine/sources.nix b/pkgs/applications/emulators/wine/sources.nix
index 69e720f47861..2ebeb7658aa9 100644
--- a/pkgs/applications/emulators/wine/sources.nix
+++ b/pkgs/applications/emulators/wine/sources.nix
@@ -241,7 +241,7 @@ rec {
   winetricks = fetchFromGitHub rec {
     # https://github.com/Winetricks/winetricks/releases
     version = "00427b6";
-    hash = "";
+    hash = "sha256-yC0uWjjBnvNMWL2o7emAq74FC89TGk5ZA74iy5F+8QM=";
     owner = "Winetricks";
     repo = "winetricks";
     rev = version;
