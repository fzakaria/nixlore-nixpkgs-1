From: "Vilsol" <me@vil.so>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gnomeExtensions: openweather-refined rename
Date: Sun, 07 Apr 2024 02:57:23 +0000
Message-ID: <302252.patch.fd5ab1756f30@nixpkgs.nixlore.dev>
In-Reply-To: <302252@nixpkgs.nixlore.dev>
References: <302252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302252/commits/fd5ab1756f3029a2effa27de38ee4e60557cdfbe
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
