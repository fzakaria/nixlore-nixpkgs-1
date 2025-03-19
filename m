From: =?utf-8?q?Quirin_Br=C3=A4ndli?= <qbraendli@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Fix: Add qf0xb to nwg-displays.
Date: Wed, 19 Mar 2025 12:44:50 +0000
Message-ID: <391273.patch.3c80deb49e1f@nixpkgs.nixlore.dev>
In-Reply-To: <391273@nixpkgs.nixlore.dev>
References: <391273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391273/commits/3c80deb49e1f52501e44122ca9c83434b5f72c0b
X-GitHub-Login: QF0xB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nw/nwg-displays/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/nw/nwg-displays/package.nix b/pkgs/by-name/nw/nwg-displays/package.nix
index 583b074567e4..f3af5071e233 100644
--- a/pkgs/by-name/nw/nwg-displays/package.nix
+++ b/pkgs/by-name/nw/nwg-displays/package.nix
@@ -61,7 +61,7 @@ python3Packages.buildPythonApplication rec {
   # Upstream has no tests
   doCheck = false;
 
-  meta = {
+  meta = with lib; {
     homepage = "https://github.com/nwg-piotr/nwg-displays";
     description = "Output management utility for Sway and Hyprland";
     license = lib.licenses.mit;
