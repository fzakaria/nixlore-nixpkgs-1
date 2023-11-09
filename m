From: "Jared Baur" <jaredbaur@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ubootTools: add `mkeficapsule` to installed tools
Date: Thu, 09 Nov 2023 22:43:52 +0000
Message-ID: <266547.patch.d8c6eaa95b77@nixpkgs.nixlore.dev>
In-Reply-To: <266547@nixpkgs.nixlore.dev>
References: <266547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266547/commits/d8c6eaa95b775101ac7a7060137aae356008f910
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This tool is useful for generating UEFI capsule files that can be
consumed by u-boot for firmware updates.
---
 pkgs/misc/uboot/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/misc/uboot/default.nix b/pkgs/misc/uboot/default.nix
index 8142ede3407d..051bfd3500d6 100644
--- a/pkgs/misc/uboot/default.nix
+++ b/pkgs/misc/uboot/default.nix
@@ -199,6 +199,7 @@ in
       "tools/mkenvimage"
       "tools/mkimage"
       "tools/env/fw_printenv"
+      "tools/mkeficapsule"
     ];
 
     pythonScriptsToInstall = {
