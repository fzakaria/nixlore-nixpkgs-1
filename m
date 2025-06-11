From: "bndlfm" <firefliesandlightningbugs@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/12] updated winetricks
Date: Wed, 11 Jun 2025 17:28:58 +0000
Message-ID: <415903.patch.44d7f192ce40@nixpkgs.nixlore.dev>
In-Reply-To: <415903@nixpkgs.nixlore.dev>
References: <415903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415903/commits/44d7f192ce402ca19eecc725696f7e8a77b69086
X-GitHub-Login: bndlfm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/emulators/wine/sources.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/emulators/wine/sources.nix b/pkgs/applications/emulators/wine/sources.nix
index 38bbca910c7a..56c2822034ed 100644
--- a/pkgs/applications/emulators/wine/sources.nix
+++ b/pkgs/applications/emulators/wine/sources.nix
@@ -240,11 +240,11 @@ rec {
 
   winetricks = fetchFromGitHub rec {
     # https://github.com/Winetricks/winetricks/releases
-    version = "20250102";
-    hash = "sha256-Km2vVTYsLs091cjmNTW8Kqku3vdsEA0imTtZfqZWDQo=";
+    # version = "20250102";
+    hash = "";
     owner = "Winetricks";
     repo = "winetricks";
-    rev = version;
+    rev = "00427b6";
 
     updateScript = writeShellScript "update-winetricks" ''
       ${updateScriptPreamble}
