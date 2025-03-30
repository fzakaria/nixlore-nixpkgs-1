From: "Sora Tonami" <ms0503@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stm32cubemx: fix dependencies
Date: Sun, 30 Mar 2025 10:05:20 +0000
Message-ID: <394566.patch.42fd97392fa5@nixpkgs.nixlore.dev>
In-Reply-To: <394566@nixpkgs.nixlore.dev>
References: <394566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394566/commits/42fd97392fa50e44c8ac98924d6e78c57314922b
X-GitHub-Login: ms0503
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stm32cubemx/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/st/stm32cubemx/package.nix b/pkgs/by-name/st/stm32cubemx/package.nix
index 6fd08edbb04a..d7966caec68e 100644
--- a/pkgs/by-name/st/stm32cubemx/package.nix
+++ b/pkgs/by-name/st/stm32cubemx/package.nix
@@ -133,5 +133,8 @@ buildFHSEnv {
       xorg.libXext
       xorg.libXfixes
       xorg.libXrandr
+      libgcrypt
+      openssl
+      udev
     ];
 }
