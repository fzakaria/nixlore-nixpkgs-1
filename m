From: "linuxissuper" <m+nix@linuxistcool.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] psensor: add libappindicator to buildInputs
Date: Sat, 14 Oct 2023 15:16:00 +0000
Message-ID: <261080.patch.0582e39181ad@nixpkgs.nixlore.dev>
In-Reply-To: <261080@nixpkgs.nixlore.dev>
References: <261080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261080/commits/0582e39181ad04b427a784aadd8ea960acc50263
X-GitHub-Login: linuxissuper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/system/psensor/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/tools/system/psensor/default.nix b/pkgs/tools/system/psensor/default.nix
index ba5cc4b3a622..b6c6e947b0c4 100644
--- a/pkgs/tools/system/psensor/default.nix
+++ b/pkgs/tools/system/psensor/default.nix
@@ -10,6 +10,7 @@
 , udisks2
 , libXNVCtrl
 , wrapGAppsHook
+, libappindicator
 }:
 
 stdenv.mkDerivation rec {
@@ -31,6 +32,7 @@ stdenv.mkDerivation rec {
     gtk3
     libnotify
     udisks2
+    libappindicator
   ];
 
   preConfigure = ''
