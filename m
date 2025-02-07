From: "Litchi Pi" <litchi.pi@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fixup: debootstrap: Add util-linux to bin path
Date: Fri, 07 Feb 2025 12:08:34 +0000
Message-ID: <380066.patch.482e33699dcb@nixpkgs.nixlore.dev>
In-Reply-To: <380066@nixpkgs.nixlore.dev>
References: <380066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380066/commits/482e33699dcb1e289ac220b2c5380656303ec3aa
X-GitHub-Login: litchipi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Litchi Pi <litchi.pi@proton.me>
---
 pkgs/by-name/de/debootstrap/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/de/debootstrap/package.nix b/pkgs/by-name/de/debootstrap/package.nix
index 4b695797117d..b784f5980be4 100644
--- a/pkgs/by-name/de/debootstrap/package.nix
+++ b/pkgs/by-name/de/debootstrap/package.nix
@@ -37,6 +37,7 @@ let
     gnutar
     gzip
     perl
+    util-linux
     wget
     xz
   ];
