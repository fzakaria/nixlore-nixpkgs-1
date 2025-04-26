From: "fzdslr-nw" <fzdslr@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] liburcu: add loongarch64 support
Date: Sat, 26 Apr 2025 08:13:01 +0000
Message-ID: <401968.patch.a491e0d01587@nixpkgs.nixlore.dev>
In-Reply-To: <401968@nixpkgs.nixlore.dev>
References: <401968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401968/commits/a491e0d01587ecff22ed82dc2d44706bc59f2609
X-GitHub-Login: FZDSLR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/liburcu/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/li/liburcu/package.nix b/pkgs/by-name/li/liburcu/package.nix
index c3e78a6fbb1a..155ff34d39cc 100644
--- a/pkgs/by-name/li/liburcu/package.nix
+++ b/pkgs/by-name/li/liburcu/package.nix
@@ -40,6 +40,7 @@ stdenv.mkDerivation rec {
       ++ platforms.mips
       ++ platforms.m68k
       ++ platforms.riscv
+      ++ platforms.loongarch64
     );
     maintainers = [ maintainers.bjornfor ];
   };
