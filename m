From: "misuzu" <bakalolka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linux/common-config: fix typo (isLoongarch64 -> isLoongArch64)
Date: Fri, 10 Jan 2025 18:49:38 +0000
Message-ID: <372726.patch.08b8ea1361e4@nixpkgs.nixlore.dev>
In-Reply-To: <372726@nixpkgs.nixlore.dev>
References: <372726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372726/commits/08b8ea1361e4ebde03ff5c36ccfe187b471f4d66
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/kernel/common-config.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
index c1c1785b46cc..43ed0d9aef95 100644
--- a/pkgs/os-specific/linux/kernel/common-config.nix
+++ b/pkgs/os-specific/linux/kernel/common-config.nix
@@ -509,7 +509,7 @@ let
           with stdenv.hostPlatform;
           (lib.versionAtLeast version "5.13" && (isx86 || isPower64))
           || (lib.versionAtLeast version "6.2" && isAarch64 && !stdenv.cc.isClang)
-          || (lib.versionAtLeast version "6.5" && isLoongarch64 && !stdenv.cc.isClang)
+          || (lib.versionAtLeast version "6.5" && isLoongArch64 && !stdenv.cc.isClang)
           || (lib.versionAtLeast version "6.10" && isRiscV64 && !stdenv.cc.isClang)
         ) yes;
 
