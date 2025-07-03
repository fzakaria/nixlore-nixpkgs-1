From: "Alex Franchuk" <alex.franchuk@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libreswan: remove afranchuk as maintainer
Date: Thu, 03 Jul 2025 20:03:09 +0000
Message-ID: <422191.patch.2650a0c50fa5@nixpkgs.nixlore.dev>
In-Reply-To: <422191@nixpkgs.nixlore.dev>
References: <422191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422191/commits/2650a0c50fa5cf108bcd48a5fa28794a043035df
X-GitHub-Login: afranchuk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libreswan/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/li/libreswan/package.nix b/pkgs/by-name/li/libreswan/package.nix
index 88830a897690..3c01d04146fe 100644
--- a/pkgs/by-name/li/libreswan/package.nix
+++ b/pkgs/by-name/li/libreswan/package.nix
@@ -133,7 +133,6 @@ stdenv.mkDerivation rec {
       mpl20
     ];
     maintainers = with maintainers; [
-      afranchuk
       rnhmjoj
     ];
     mainProgram = "ipsec";
