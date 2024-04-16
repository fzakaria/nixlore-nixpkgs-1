From: "Vilsol" <me@vil.so>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnomeExtensions: openweather-refined rename
Date: Tue, 16 Apr 2024 12:17:19 +0000
Message-ID: <304537.patch.2b057844c167@nixpkgs.nixlore.dev>
In-Reply-To: <304537@nixpkgs.nixlore.dev>
References: <304537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304537/commits/2b057844c1677a1ffe1bb416f1c007fa2ff37192
X-GitHub-Login: Vilsol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/gnome/extensions/extensionRenames.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/desktops/gnome/extensions/extensionRenames.nix b/pkgs/desktops/gnome/extensions/extensionRenames.nix
index b3aaf3fa1588..944f87c3b156 100644
--- a/pkgs/desktops/gnome/extensions/extensionRenames.nix
+++ b/pkgs/desktops/gnome/extensions/extensionRenames.nix
@@ -17,6 +17,8 @@
   "batime@martin.zurowietz.de" = "battery-time";
   "batterytime@typeof.pw" = "battery-time-2";
 
+  "openweather-extension@penguin-teal.github.io" = "openweather-refined";
+
   # ############################################################################
   # These are conflicts for older extensions (i.e. they don't support the latest GNOME version).
   # Make sure to move them up once they are updated
