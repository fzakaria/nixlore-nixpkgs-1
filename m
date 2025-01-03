From: "Komo" <afiqquraisyzulkarnain@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] openutau: Remove trailing whitespaces
Date: Fri, 03 Jan 2025 01:44:14 +0000
Message-ID: <370443.patch.4c74e1e45784@nixpkgs.nixlore.dev>
In-Reply-To: <370443@nixpkgs.nixlore.dev>
References: <370443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370443/commits/4c74e1e457848f4a48d375a302ce422ae280ecff
X-GitHub-Login: asumbek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/openutau/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/audio/openutau/default.nix b/pkgs/applications/audio/openutau/default.nix
index b49f61bde195..de369f322a7a 100644
--- a/pkgs/applications/audio/openutau/default.nix
+++ b/pkgs/applications/audio/openutau/default.nix
@@ -27,7 +27,7 @@ buildDotnetModule rec {
     (makeDesktopItem {
       name = "openutau";
       desktopName = "OpenUtau";
-      startupWMClass = "openutau";  
+      startupWMClass = "openutau";
       icon = "openutau";
       genericName = "Utau";
       comment = "Open source UTAU successor";
