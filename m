From: "DavHau" <hsngrmpf+github@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] all-hardare: remove obsolete import of zydas-zd1211.nix
Date: Thu, 12 Dec 2024 05:25:41 +0000
Message-ID: <364479.patch.b8d04f5831ee@nixpkgs.nixlore.dev>
In-Reply-To: <364479@nixpkgs.nixlore.dev>
References: <364479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364479/commits/b8d04f5831ee0b91a6ff8f4fc316f325e794c93e
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is already included via the above`hardware.enableRedistributableFirmware = true`
---
 nixos/modules/profiles/all-hardware.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/nixos/modules/profiles/all-hardware.nix b/nixos/modules/profiles/all-hardware.nix
index 970b76cfbfdf..a5f76b80323d 100644
--- a/nixos/modules/profiles/all-hardware.nix
+++ b/nixos/modules/profiles/all-hardware.nix
@@ -110,8 +110,4 @@ in
 
   # Include lots of firmware.
   hardware.enableRedistributableFirmware = true;
-
-  imports =
-    [ ../hardware/network/zydas-zd1211.nix ];
-
 }
