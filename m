From: "Andrew Marshall" <andrew@johnandrewmarshall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] supercollider: set mainProgram
Date: Tue, 13 May 2025 05:10:20 +0000
Message-ID: <406662.patch.f253cfaca264@nixpkgs.nixlore.dev>
In-Reply-To: <406662@nixpkgs.nixlore.dev>
References: <406662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406662/commits/f253cfaca26490f9afac3d1e345aa64d189b413c
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Has a few executables, but the GUI one seems most reasonable as the
default.
---
 pkgs/by-name/su/supercollider/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/su/supercollider/package.nix b/pkgs/by-name/su/supercollider/package.nix
index a2931b5b5b6a..486b053b0902 100644
--- a/pkgs/by-name/su/supercollider/package.nix
+++ b/pkgs/by-name/su/supercollider/package.nix
@@ -108,6 +108,7 @@ mkDerivation rec {
     homepage = "https://supercollider.github.io";
     changelog = "https://github.com/supercollider/supercollider/blob/Version-${version}/CHANGELOG.md";
     maintainers = [ ];
+    mainProgram = "scide";
     license = licenses.gpl3Plus;
     platforms = platforms.linux;
   };
