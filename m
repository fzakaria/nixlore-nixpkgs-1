From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cardinal: 24.12 -> 25.06
Date: Sun, 22 Jun 2025 14:52:26 +0000
Message-ID: <419009.patch.a3dd1071dd20@nixpkgs.nixlore.dev>
In-Reply-To: <419009@nixpkgs.nixlore.dev>
References: <419009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419009/commits/a3dd1071dd208f38c973d48f0a6ab1f3038af485
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cardinal/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ca/cardinal/package.nix b/pkgs/by-name/ca/cardinal/package.nix
index 3c26e9975ffb..7e8d35256a0e 100644
--- a/pkgs/by-name/ca/cardinal/package.nix
+++ b/pkgs/by-name/ca/cardinal/package.nix
@@ -28,11 +28,11 @@
 
 stdenv.mkDerivation rec {
   pname = "cardinal";
-  version = "24.12";
+  version = "25.06";
 
   src = fetchurl {
     url = "https://github.com/DISTRHO/Cardinal/releases/download/${version}/cardinal+deps-${version}.tar.xz";
-    hash = "sha256-iXurkftPCfTL3a2zH1RSGIyMISFiUhDawyndNhY8Ynk=";
+    hash = "sha256-siZbbYrMGjhiof2M2ZBl2gekePuwsKvR8uZCdjyywiE=";
   };
 
   prePatch = ''
