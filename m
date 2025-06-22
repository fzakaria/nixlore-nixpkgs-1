From: "Ryan Yin" <xiaoyin_c@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 35/41] zoxide: add ryan4yin as a maintainer
Date: Sun, 22 Jun 2025 05:00:16 +0000
Message-ID: <418916.patch.745b2deeb737@nixpkgs.nixlore.dev>
In-Reply-To: <418916@nixpkgs.nixlore.dev>
References: <418916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418916/commits/745b2deeb737a3a0022d9635fc97b37665be8ffb
X-GitHub-Login: ryan4yin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zo/zoxide/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/zo/zoxide/package.nix b/pkgs/by-name/zo/zoxide/package.nix
index bcd33cc1d65f..6fedee757560 100644
--- a/pkgs/by-name/zo/zoxide/package.nix
+++ b/pkgs/by-name/zo/zoxide/package.nix
@@ -50,6 +50,7 @@ rustPlatform.buildRustPackage rec {
       cole-h
       SuperSandro2000
       matthiasbeyer
+      ryan4yin
     ];
     mainProgram = "zoxide";
   };
