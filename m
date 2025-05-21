From: "Liam Murphy" <liampm32@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] openocd: unmark as broken on Darwin
Date: Wed, 21 May 2025 12:24:04 +0000
Message-ID: <409397.patch.0651c9a51a3a@nixpkgs.nixlore.dev>
In-Reply-To: <409397@nixpkgs.nixlore.dev>
References: <409397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409397/commits/0651c9a51a3a522de1a49bbd6685336673daf220
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 5de8edee04f3f00742a960c139328411a8913947)
---
 pkgs/by-name/op/openocd/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/op/openocd/package.nix b/pkgs/by-name/op/openocd/package.nix
index f7d326599f7d..618b998eefcb 100644
--- a/pkgs/by-name/op/openocd/package.nix
+++ b/pkgs/by-name/op/openocd/package.nix
@@ -97,6 +97,5 @@ stdenv.mkDerivation rec {
       prusnak
     ];
     platforms = platforms.unix ++ platforms.windows;
-    broken = stdenv.hostPlatform.isDarwin;
   };
 }
