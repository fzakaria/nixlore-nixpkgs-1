From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nstool: 1.9.0 -> 1.9.1
Date: Wed, 21 Aug 2024 20:20:18 +0000
Message-ID: <336397.patch.a8b5fb605b31@nixpkgs.nixlore.dev>
In-Reply-To: <336397@nixpkgs.nixlore.dev>
References: <336397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336397/commits/a8b5fb605b31703029592ebacc17049ea4ac626e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ns/nstool/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ns/nstool/package.nix b/pkgs/by-name/ns/nstool/package.nix
index d8da97e3c2de..77c8dbe25e14 100644
--- a/pkgs/by-name/ns/nstool/package.nix
+++ b/pkgs/by-name/ns/nstool/package.nix
@@ -6,13 +6,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "nstool";
-  version = "1.9.0";
+  version = "1.9.1";
 
   src = fetchFromGitHub {
     owner = "jakcron";
     repo = "nstool";
     rev = "refs/tags/v${finalAttrs.version}";
-    hash = "sha256-NGuosc4Vwc4WA+b7mtn2WyJFPI4xfx/vJsd8S58js+U=";
+    hash = "sha256-FF+USFL5Y6MkAKvfR05D/+L/XJSmkiSp9WLbF7Gg2V8=";
     fetchSubmodules = true;
   };
 
