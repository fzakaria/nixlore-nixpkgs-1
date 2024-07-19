From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] musl: remove dtzWill as maintainer
Date: Fri, 19 Jul 2024 02:41:17 +0000
Message-ID: <328327.patch.f9f9335173f1@nixpkgs.nixlore.dev>
In-Reply-To: <328327@nixpkgs.nixlore.dev>
References: <328327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328327/commits/f9f9335173f14757ece1290fa13114d70101ae3b
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since theey is not active in a long span of time.

Also, add AndersonTorres.
---
 pkgs/os-specific/linux/musl/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/musl/default.nix b/pkgs/os-specific/linux/musl/default.nix
index eb2487936647..f308a9c667b6 100644
--- a/pkgs/os-specific/linux/musl/default.nix
+++ b/pkgs/os-specific/linux/musl/default.nix
@@ -156,6 +156,9 @@ stdenv.mkDerivation rec {
       "mipsel-linux" "mips64el-linux" "powerpc64-linux" "powerpc64le-linux"
       "riscv64-linux" "s390x-linux"
     ];
-    maintainers = with maintainers; [ thoughtpolice dtzWill ];
+    maintainers = with maintainers; [
+      AndersonTorres
+      thoughtpolice
+    ];
   };
 }
