From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] udocker: 1.3.16 -> 1.3.17
Date: Thu, 29 Aug 2024 15:29:52 +0000
Message-ID: <338206.patch.d26984e79e03@nixpkgs.nixlore.dev>
In-Reply-To: <338206@nixpkgs.nixlore.dev>
References: <338206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338206/commits/d26984e79e030a9ccc0167c3b6a114ceafca6b54
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/indigo-dc/udocker/compare/refs/tags/1.3.16...1.3.17

Changelog: https://github.com/indigo-dc/udocker/releases/tag/1.3.17
---
 pkgs/tools/virtualization/udocker/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/virtualization/udocker/default.nix b/pkgs/tools/virtualization/udocker/default.nix
index 21fc0d1f838f..8f0afedfd9cb 100644
--- a/pkgs/tools/virtualization/udocker/default.nix
+++ b/pkgs/tools/virtualization/udocker/default.nix
@@ -8,13 +8,13 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "udocker";
-  version = "1.3.16";
+  version = "1.3.17";
 
   src = fetchFromGitHub {
     owner = "indigo-dc";
     repo = "udocker";
     rev = "refs/tags/${version}";
-    hash = "sha256-PUbNFvKaF41egGMypdkmVFCt1bWmTCWR5iQNOt/L4+Y=";
+    hash = "sha256-P49fkLvdCm/Eco+nD3SGM04PRQatBzq9CHlayueQetk=";
   };
 
   # crun patchelf proot runc fakechroot
