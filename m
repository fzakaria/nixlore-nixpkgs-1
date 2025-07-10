From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] steam: add xdg-utils to fhsenv
Date: Thu, 10 Jul 2025 06:20:10 +0000
Message-ID: <423959.patch.d8ff41798b90@nixpkgs.nixlore.dev>
In-Reply-To: <423959@nixpkgs.nixlore.dev>
References: <423959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423959/commits/d8ff41798b9052fc5c24d45202d41f573d66a720
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #423871
---
 pkgs/by-name/st/steam/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/st/steam/package.nix b/pkgs/by-name/st/steam/package.nix
index 0a9ba6105321..7d7a18405606 100644
--- a/pkgs/by-name/st/steam/package.nix
+++ b/pkgs/by-name/st/steam/package.nix
@@ -45,6 +45,7 @@ let
           lsb-release # not documented, called from Big Picture
           pciutils # not documented, complains about lspci on startup
           glibc_multi.bin
+          xdg-utils # calls xdg-open occasionally
           xz
           zenity
 
