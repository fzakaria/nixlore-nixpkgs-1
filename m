From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] kdePackages.ksystemstats: cmakeFlags -> extraCmakeFlags
Date: Thu, 17 Apr 2025 11:38:39 +0000
Message-ID: <399446.patch.5db112e82f3e@nixpkgs.nixlore.dev>
In-Reply-To: <399446@nixpkgs.nixlore.dev>
References: <399446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399446/commits/5db112e82f3e08b67f98bf4d263b5f74152a2e87
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just for consistency.
---
 pkgs/kde/plasma/ksystemstats/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/kde/plasma/ksystemstats/default.nix b/pkgs/kde/plasma/ksystemstats/default.nix
index 5582de47cb9f..75e6d22f223e 100644
--- a/pkgs/kde/plasma/ksystemstats/default.nix
+++ b/pkgs/kde/plasma/ksystemstats/default.nix
@@ -16,7 +16,7 @@ mkKdeDerivation {
     libnl
   ];
 
-  cmakeFlags = [
+  extraCmakeFlags = [
     "-DSYSTEMSTATS_DBUS_INTERFACE=${libksysguard}/share/dbus-1/interfaces/org.kde.ksystemstats1.xml"
   ];
 }
