From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] kdePackages.kfilemetadata: add new kcodecs dependency
Date: Fri, 12 Apr 2024 16:33:13 +0000
Message-ID: <303657.patch.d202fd07ed28@nixpkgs.nixlore.dev>
In-Reply-To: <303657@nixpkgs.nixlore.dev>
References: <303657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303657/commits/d202fd07ed282aca9485ef66fd75a9c1353abf48
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/frameworks/kfilemetadata/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/kde/frameworks/kfilemetadata/default.nix b/pkgs/kde/frameworks/kfilemetadata/default.nix
index 0e9fd5489e7e..b6b5f3a7bfbd 100644
--- a/pkgs/kde/frameworks/kfilemetadata/default.nix
+++ b/pkgs/kde/frameworks/kfilemetadata/default.nix
@@ -5,6 +5,7 @@
   ebook_tools,
   exiv2,
   ffmpeg,
+  kcodecs,
   kconfig,
   kdegraphics-mobipocket,
   libappimage,
@@ -17,5 +18,5 @@ mkKdeDerivation {
   patches = [./cmake-install-paths.patch];
 
   extraNativeBuildInputs = [pkg-config];
-  extraBuildInputs = [attr ebook_tools exiv2 ffmpeg kconfig kdegraphics-mobipocket libappimage];
+  extraBuildInputs = [attr ebook_tools exiv2 ffmpeg kcodecs kconfig kdegraphics-mobipocket libappimage];
 }
