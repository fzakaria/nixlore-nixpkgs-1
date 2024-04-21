From: "Naxdy" <naxdy@naxdy.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] kdePackages/kweather: format
Date: Sun, 21 Apr 2024 08:19:35 +0000
Message-ID: <305690.patch.e3e0865670f3@nixpkgs.nixlore.dev>
In-Reply-To: <305690@nixpkgs.nixlore.dev>
References: <305690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305690/commits/e3e0865670f36ee0e7803ee783a390d19649b80f
X-GitHub-Login: Naxdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/gear/kweather/default.nix | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/kde/gear/kweather/default.nix b/pkgs/kde/gear/kweather/default.nix
index 1063aab2faf0..03780355df12 100644
--- a/pkgs/kde/gear/kweather/default.nix
+++ b/pkgs/kde/gear/kweather/default.nix
@@ -1,14 +1,14 @@
-{
-  mkKdeDerivation,
-  qtsvg,
-  qtcharts,
-  qqc2-desktop-style,
-  kholidays,
-  python3,
+{ mkKdeDerivation
+, qtsvg
+, qtcharts
+, qqc2-desktop-style
+, kholidays
+, python3
+,
 }:
 mkKdeDerivation {
   pname = "kweather";
 
-  extraBuildInputs = [qtsvg qtcharts qqc2-desktop-style kholidays python3];
+  extraBuildInputs = [ qtsvg qtcharts qqc2-desktop-style kholidays python3 ];
   meta.mainProgram = "kweather";
 }
