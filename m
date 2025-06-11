From: "bndlfm" <firefliesandlightningbugs@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/12] uncommented version and changed it to rev so as not to break winetricks.nix
Date: Wed, 11 Jun 2025 17:28:59 +0000
Message-ID: <415903.patch.641732678418@nixpkgs.nixlore.dev>
In-Reply-To: <415903@nixpkgs.nixlore.dev>
References: <415903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415903/commits/641732678418a0fac7e66b6af6c9f0b286663a35
X-GitHub-Login: bndlfm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/emulators/wine/sources.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/emulators/wine/sources.nix b/pkgs/applications/emulators/wine/sources.nix
index 56c2822034ed..f3a9d8935a07 100644
--- a/pkgs/applications/emulators/wine/sources.nix
+++ b/pkgs/applications/emulators/wine/sources.nix
@@ -240,7 +240,7 @@ rec {
 
   winetricks = fetchFromGitHub rec {
     # https://github.com/Winetricks/winetricks/releases
-    # version = "20250102";
+    version = "00427b6";
     hash = "";
     owner = "Winetricks";
     repo = "winetricks";
