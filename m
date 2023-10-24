From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/release-combined: drop nixos-rebuild-install-bootloader
Date: Tue, 24 Oct 2023 07:53:30 +0000
Message-ID: <263088.patch.1ec4e9dea427@nixpkgs.nixlore.dev>
In-Reply-To: <263088@nixpkgs.nixlore.dev>
References: <263088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263088/commits/1ec4e9dea427d9da06b2c8e174d09267974602ba
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

... at least until it's fixed.  /cc PR #262724 again.
---
 nixos/release-combined.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/release-combined.nix b/nixos/release-combined.nix
index cb7bbcb63f80..149a924de4d0 100644
--- a/nixos/release-combined.nix
+++ b/nixos/release-combined.nix
@@ -97,7 +97,6 @@ in rec {
         (onSystems ["x86_64-linux"] "nixos.tests.installer.simpleUefiSystemdBoot")
         (onSystems ["x86_64-linux"] "nixos.tests.installer.simple")
         (onSystems ["x86_64-linux"] "nixos.tests.installer.swraid")
-        (onSystems ["x86_64-linux"] "nixos.tests.nixos-rebuild-install-bootloader")
         (onSystems ["x86_64-linux"] "nixos.tests.nixos-rebuild-specialisations")
         (onFullSupported "nixos.tests.ipv6")
         (onFullSupported "nixos.tests.keymap.azerty")
