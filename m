From: =?utf-8?q?J=C3=B6rg_Thalheim?= <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] linuxPackages.ena: add arianvp as maintainer
Date: Thu, 23 May 2024 09:34:50 +0000
Message-ID: <313941.patch.37b2df819b7a@nixpkgs.nixlore.dev>
In-Reply-To: <313941@nixpkgs.nixlore.dev>
References: <313941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313941/commits/37b2df819b7a4e6f74e8b2f3f52d885cafeda4e4
X-GitHub-Login: kiike
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/ena/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/os-specific/linux/ena/default.nix b/pkgs/os-specific/linux/ena/default.nix
index 6dcbc708798b..76d3a365c031 100644
--- a/pkgs/os-specific/linux/ena/default.nix
+++ b/pkgs/os-specific/linux/ena/default.nix
@@ -53,6 +53,7 @@ stdenv.mkDerivation rec {
     maintainers = with maintainers; [
       eelco
       sielicki
+      arianvp
     ];
     platforms = platforms.linux;
   };
