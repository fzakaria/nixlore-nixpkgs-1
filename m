From: "Mikael Voss" <mvs@nyantec.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/doc/rl-2605: note changes to boot.kernel.sysctl
Date: Sat, 22 Mar 2025 15:42:24 +0000
Message-ID: <392127.patch.9d6d73ec33cb@nixpkgs.nixlore.dev>
In-Reply-To: <392127@nixpkgs.nixlore.dev>
References: <392127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392127/commits/9d6d73ec33cba01c16095f59966ddbb47632a027
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/release-notes/rl-2605.section.md | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/doc/manual/release-notes/rl-2605.section.md b/nixos/doc/manual/release-notes/rl-2605.section.md
index 25b0831157fe..e807bf381b7d 100644
--- a/nixos/doc/manual/release-notes/rl-2605.section.md
+++ b/nixos/doc/manual/release-notes/rl-2605.section.md
@@ -201,6 +201,8 @@ See <https://github.com/NixOS/nixpkgs/issues/481673>.
 
 - `hyphen` now supports over 40 language variants through `hyphenDicts` and now allows to enable all supported languages through `hyphenDicts.all`.
 
+- [`boot.kernel.sysctl`](#opt-boot.kernel.sysctl) now accepts a nested attribute set and applies the options as they become available in `/proc/sys`.
+
 - [services.resolved](#opt-services.resolved.enable) module was converted to RFC42-style settings. The moved options have also been renamed to match the upstream names. Aliases mean current configs will continue to function, but users should move to the new options as convenient.
 
 - Support for Bluetooth audio based on `bluez-alsa` has been added to the `hardware.alsa` module. It can be enabled with the new [enableBluetooth](#opt-hardware.alsa.enableBluetooth) option.
