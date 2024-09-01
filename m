From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kongress: add missing dependencies
Date: Sun, 01 Sep 2024 12:08:03 +0000
Message-ID: <338788.patch.0fd0c7d8770b@nixpkgs.nixlore.dev>
In-Reply-To: <338788@nixpkgs.nixlore.dev>
References: <338788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338788/commits/0fd0c7d8770b49c829de81cdf3c9364e2e740b16
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closes #338765
---
 pkgs/kde/gear/kongress/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/kde/gear/kongress/default.nix b/pkgs/kde/gear/kongress/default.nix
index 8ac8807eb68e..e91c9cf59069 100644
--- a/pkgs/kde/gear/kongress/default.nix
+++ b/pkgs/kde/gear/kongress/default.nix
@@ -1,9 +1,11 @@
 {
   mkKdeDerivation,
+  kcontacts,
+  qtlocation,
   qtsvg,
 }:
 mkKdeDerivation {
   pname = "kongress";
 
-  extraBuildInputs = [qtsvg];
+  extraBuildInputs = [kcontacts qtsvg qtlocation];
 }
