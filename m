From: "FliegendeWurst" <2012gdwu+github@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] auto-cpufreq: copy icon to correct location
Date: Fri, 18 Oct 2024 12:50:11 +0000
Message-ID: <349532.patch.9c2f72fc5821@nixpkgs.nixlore.dev>
In-Reply-To: <349532@nixpkgs.nixlore.dev>
References: <349532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349532/commits/9c2f72fc58215ef28acfe6bd55f4b5b296c1ca7c
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/au/auto-cpufreq/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/au/auto-cpufreq/package.nix b/pkgs/by-name/au/auto-cpufreq/package.nix
index 244735554010..3a87f2ac0cbe 100644
--- a/pkgs/by-name/au/auto-cpufreq/package.nix
+++ b/pkgs/by-name/au/auto-cpufreq/package.nix
@@ -82,7 +82,7 @@ python3Packages.buildPythonPackage rec {
     mkdir -p $out/share/applications
     mkdir $out/share/pixmaps
     cp scripts/auto-cpufreq-gtk.desktop $out/share/applications
-    cp images/icon.png $out/share/pixmaps/auto-cpufreq.python3Packages
+    cp images/icon.png $out/share/pixmaps/auto-cpufreq.png
 
     # polkit policy
     mkdir -p $out/share/polkit-1/actions
