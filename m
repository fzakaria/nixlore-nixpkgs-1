From: =?utf-8?q?Maciej_Kr=C3=BCger?= <mkg20001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libnl-tiny: build only on linux
Date: Fri, 24 Nov 2023 05:51:22 +0000
Message-ID: <269565.patch.63a6e39b28fb@nixpkgs.nixlore.dev>
In-Reply-To: <269565@nixpkgs.nixlore.dev>
References: <269565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269565/commits/63a6e39b28fbf9e78a4f3970872060cbd2778ec5
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 73f9b84ea674d7f915351fad5d8c734e4e89ae58)
---
 pkgs/os-specific/linux/libnl-tiny/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/libnl-tiny/default.nix b/pkgs/os-specific/linux/libnl-tiny/default.nix
index 2f5d1d0999a0..ec39b560826d 100644
--- a/pkgs/os-specific/linux/libnl-tiny/default.nix
+++ b/pkgs/os-specific/linux/libnl-tiny/default.nix
@@ -23,6 +23,6 @@ stdenv.mkDerivation {
     homepage = "https://git.openwrt.org/?p=project/libnl-tiny.git;a=summary";
     license = licenses.isc;
     maintainers = with maintainers; [ mkg20001 ];
-    platforms = platforms.all;
+    platforms = platforms.linux;
   };
 }
