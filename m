From: "Naxdy" <naxdy@naxdy.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] kdePackages/kweather: add `python3` to `extraBuildInputs`
Date: Sun, 21 Apr 2024 08:19:34 +0000
Message-ID: <305690.patch.a6060c913e1a@nixpkgs.nixlore.dev>
In-Reply-To: <305690@nixpkgs.nixlore.dev>
References: <305690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305690/commits/a6060c913e1aa90d353a65b08a2894c23c4d8229
X-GitHub-Login: Naxdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/gear/kweather/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/kde/gear/kweather/default.nix b/pkgs/kde/gear/kweather/default.nix
index 561a646f0261..1063aab2faf0 100644
--- a/pkgs/kde/gear/kweather/default.nix
+++ b/pkgs/kde/gear/kweather/default.nix
@@ -4,10 +4,11 @@
   qtcharts,
   qqc2-desktop-style,
   kholidays,
+  python3,
 }:
 mkKdeDerivation {
   pname = "kweather";
 
-  extraBuildInputs = [qtsvg qtcharts qqc2-desktop-style kholidays];
+  extraBuildInputs = [qtsvg qtcharts qqc2-desktop-style kholidays python3];
   meta.mainProgram = "kweather";
 }
