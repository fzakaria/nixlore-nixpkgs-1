From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] navicat-premium: 17.2.3 -> 17.2.5
Date: Tue, 08 Jul 2025 04:55:54 +0000
Message-ID: <423395.patch.23c5273a6868@nixpkgs.nixlore.dev>
In-Reply-To: <423395@nixpkgs.nixlore.dev>
References: <423395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423395/commits/23c5273a68681b5ec76ef6274d92bbfe3f522d88
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/na/navicat-premium/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/na/navicat-premium/package.nix b/pkgs/by-name/na/navicat-premium/package.nix
index 74eba0859009..c10d9ecbbf8c 100644
--- a/pkgs/by-name/na/navicat-premium/package.nix
+++ b/pkgs/by-name/na/navicat-premium/package.nix
@@ -6,17 +6,17 @@
 }:
 let
   pname = "navicat-premium";
-  version = "17.2.3";
+  version = "17.2.5";
 
   src =
     {
       x86_64-linux = fetchurl {
-        url = "https://web.archive.org/web/20250516003452/https://dn.navicat.com/download/navicat17-premium-en-x86_64.AppImage";
-        hash = "sha256-QGz+0D0rNkuzkLxLO/tFlif4X4Zuzpb+btkqKNOBi7c=";
+        url = "https://web.archive.org/web/20250708035214/https://dn.navicat.com/download/navicat17-premium-en-x86_64.AppImage";
+        hash = "sha256-Zqf7bSXzmp+S6TotS8gDboFlI3JrOrNMP9ZcM6E2TyE=";
       };
       aarch64-linux = fetchurl {
-        url = "https://web.archive.org/web/20250516004158/https://dn.navicat.com/download/navicat17-premium-en-aarch64.AppImage";
-        hash = "sha256-hxaqK9dPm/0mL3+LoQFeVSe14AD+tfYSNvEC9JsUvRE=";
+        url = "https://web.archive.org/web/20250708044713/https://dn.navicat.com/download/navicat17-premium-en-aarch64.AppImage";
+        hash = "sha256-10ra8WMIsH8x8QibUaq+tqp4VO2t5OL0KhwmW9v9SXw=";
       };
     }
     .${stdenv.hostPlatform.system} or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
