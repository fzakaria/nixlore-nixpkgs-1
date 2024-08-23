From: "Nigel Rook" <nigelrook@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Remove redundant documentation line
Date: Fri, 23 Aug 2024 19:19:34 +0000
Message-ID: <336842.patch.2639ad840f4e@nixpkgs.nixlore.dev>
In-Reply-To: <336842@nixpkgs.nixlore.dev>
References: <336842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336842/commits/2639ad840f4e74a9c86e551a832f3afdf036e927
X-GitHub-Login: NigelRook
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix
index 3784c89cba58..2dc6008562e1 100644
--- a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix
+++ b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix
@@ -226,7 +226,6 @@ in {
         - `"1"`: 80x50 mode, not supported by all devices
         - `"2"`: The first non-standard mode provided by the device firmware, if any
         - Any other number (as a string) - non-standard mode provided by the device firmware
-        - `"nnn"`: (Where nnn is any positive integer)
         - `"auto"`: Pick a suitable mode automatically using heuristics
         - `"max"`: Pick the highest-numbered available mode
         - `"keep"`: Keep the mode selected by firmware (the default)
