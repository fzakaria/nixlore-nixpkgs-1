From: "Philipp Jungkamp" <p.jungkamp@gmx.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] vpl-gpu-rt: add pjungkamp to maintainers
Date: Sun, 09 Jun 2024 08:58:28 +0000
Message-ID: <318489.patch.86f5a8264d52@nixpkgs.nixlore.dev>
In-Reply-To: <318489@nixpkgs.nixlore.dev>
References: <318489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318489/commits/86f5a8264d52aa718696d43d9ad27787ff31f549
X-GitHub-Login: pjungkamp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vp/vpl-gpu-rt/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/vp/vpl-gpu-rt/package.nix b/pkgs/by-name/vp/vpl-gpu-rt/package.nix
index f7da2d46a136..388574a4f955 100644
--- a/pkgs/by-name/vp/vpl-gpu-rt/package.nix
+++ b/pkgs/by-name/vp/vpl-gpu-rt/package.nix
@@ -33,6 +33,6 @@ stdenv.mkDerivation rec {
     # CMake adds x86 specific compiler flags in <source>/builder/FindGlobals.cmake
     # NOTE: https://github.com/oneapi-src/oneVPL-intel-gpu/issues/303
     broken = !stdenv.hostPlatform.isx86;
-    maintainers = [ lib.maintainers.evanrichter ];
+    maintainers = with lib.maintainers; [ evanrichter pjungkamp ];
   };
 }
