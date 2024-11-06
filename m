From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] guestfs-tools: avoid building on hydra
Date: Wed, 06 Nov 2024 11:09:18 +0000
Message-ID: <353995.patch.dd02b08a8f77@nixpkgs.nixlore.dev>
In-Reply-To: <353995@nixpkgs.nixlore.dev>
References: <353995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353995/commits/dd02b08a8f776f8f842ce2c7e2fa27a6c7231b09
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gu/guestfs-tools/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/gu/guestfs-tools/package.nix b/pkgs/by-name/gu/guestfs-tools/package.nix
index 4f0a8bf94e2a..fb790543b1a9 100644
--- a/pkgs/by-name/gu/guestfs-tools/package.nix
+++ b/pkgs/by-name/gu/guestfs-tools/package.nix
@@ -136,5 +136,6 @@ stdenv.mkDerivation (finalAttrs: {
     changelog = "https://www.libguestfs.org/guestfs-tools-release-notes-${lib.versions.majorMinor finalAttrs.version}.1.html";
     maintainers = [ ];
     platforms = lib.platforms.linux;
+    hydraPlatforms = [ ];
   };
 })
