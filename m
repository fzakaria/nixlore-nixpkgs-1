From: "alper-han" <89567766+alper-han@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] broken line deleted
Date: Sun, 10 Nov 2024 01:43:33 +0000
Message-ID: <354888.patch.2ff84e25943d@nixpkgs.nixlore.dev>
In-Reply-To: <354888@nixpkgs.nixlore.dev>
References: <354888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354888/commits/2ff84e25943dcf188fe7ddde13d65a7bc84ba693
X-GitHub-Login: alper-han
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/r8125/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/os-specific/linux/r8125/default.nix b/pkgs/os-specific/linux/r8125/default.nix
index b5201b8aac2d..3d1f23e024e6 100644
--- a/pkgs/os-specific/linux/r8125/default.nix
+++ b/pkgs/os-specific/linux/r8125/default.nix
@@ -39,7 +39,6 @@ stdenv.mkDerivation rec {
       A kernel module for Realtek 8125 2.5G network cards.
     '';
     # r8125 has been integrated into the kernel as of v5.9.1
-    #broken = lib.versionAtLeast kernel.version "5.9.1";
     license = licenses.gpl2Plus;
     platforms = platforms.linux;
     maintainers = with maintainers; [ peelz ];
