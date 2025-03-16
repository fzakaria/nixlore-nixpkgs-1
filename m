From: "Dmitry Chermnykh" <76gh6rvso@relay.firefox.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/plasma6: add qtimageformats to the requiredPackages
Date: Sun, 16 Mar 2025 05:58:24 +0000
Message-ID: <390302.patch.591fdd30b22e@nixpkgs.nixlore.dev>
In-Reply-To: <390302@nixpkgs.nixlore.dev>
References: <390302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390302/commits/591fdd30b22e41768f9dfe3c446d06ce3e9f29f0
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is needed for qt6 apps to be able to work with certain image formats such as .webp and .avif

Closes https://github.com/NixOS/nixpkgs/issues/304523

(cherry picked from commit 8abd7b32202df6c492446edb05ef925af1515e18)
---
 nixos/modules/services/desktop-managers/plasma6.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/desktop-managers/plasma6.nix b/nixos/modules/services/desktop-managers/plasma6.nix
index e263fc6ebd8f..a30d7ea7a13d 100644
--- a/nixos/modules/services/desktop-managers/plasma6.nix
+++ b/nixos/modules/services/desktop-managers/plasma6.nix
@@ -93,6 +93,7 @@ in
           kguiaddons # provides geo URL handlers
           kiconthemes # provides Qt plugins
           kimageformats # provides Qt plugins
+          qtimageformats # provides optional image formats such as .webp and .avif
           kio # provides helper service + a bunch of other stuff
           kio-admin # managing files as admin
           kio-extras # stuff for MTP, AFC, etc
