From: "Sepero" <Sepero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] Add temp-throttle to modules list
Date: Thu, 18 Jul 2024 15:57:54 +0000
Message-ID: <328210.patch.338604980ec7@nixpkgs.nixlore.dev>
In-Reply-To: <328210@nixpkgs.nixlore.dev>
References: <328210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328210/commits/338604980ec75f98ad21ba26856cffa112278302
X-GitHub-Login: Sepero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index b20e98a9f229..51af05e74f84 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -97,6 +97,7 @@
   ./hardware/sensor/iio.nix
   ./hardware/steam-hardware.nix
   ./hardware/system-76.nix
+  ./hardware/temp-throttle.nix
   ./hardware/tuxedo-keyboard.nix
   ./hardware/ubertooth.nix
   ./hardware/uinput.nix
