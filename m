From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] spirv-llvm-translator: 15.0.13 -> 15.0.14
Date: Sat, 12 Jul 2025 00:07:46 +0000
Message-ID: <424468.patch.e6d899656366@nixpkgs.nixlore.dev>
In-Reply-To: <424468@nixpkgs.nixlore.dev>
References: <424468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424468/commits/e6d8996563660fd2a0b39e761c519f04e917ce0e
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/spirv-llvm-translator/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sp/spirv-llvm-translator/package.nix b/pkgs/by-name/sp/spirv-llvm-translator/package.nix
index e90a2fa4bcf0..4bd4266ded6f 100644
--- a/pkgs/by-name/sp/spirv-llvm-translator/package.nix
+++ b/pkgs/by-name/sp/spirv-llvm-translator/package.nix
@@ -39,9 +39,9 @@ let
       hash = "sha256-PI4cT/PGqpaF5SysOTrEE4D+OcIUsIOMzww4CRPtwBQ=";
     };
     "15" = rec {
-      version = "15.0.13";
+      version = "15.0.14";
       rev = "v${version}";
-      hash = "sha256-RnGbBHUUGjIBcakQJO4nAm3/oIrQ8nkx+BC8Evw6Jmc=";
+      hash = "sha256-6DiCO2VEEQFdKmnH5vzUZ2MQ7lducb5dKkpewwx9uE4=";
     };
     "14" = {
       version = "14.0.11+unstable-2025-01-28";
