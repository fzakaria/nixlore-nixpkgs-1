From: "Stuart MacDonald" <stuart.macd@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] keybase-gui: update to 6.2.4
Date: Thu, 04 Jan 2024 23:05:34 +0000
Message-ID: <278795.patch.71437bd097d3@nixpkgs.nixlore.dev>
In-Reply-To: <278795@nixpkgs.nixlore.dev>
References: <278795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278795/commits/71437bd097d338a6f345c5f116faf5b9d4eac0f6
X-GitHub-Login: stuzenz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/keybase/gui.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/tools/security/keybase/gui.nix b/pkgs/tools/security/keybase/gui.nix
index cf3d4bbee0c8..c7e698b22e6b 100644
--- a/pkgs/tools/security/keybase/gui.nix
+++ b/pkgs/tools/security/keybase/gui.nix
@@ -11,7 +11,6 @@ in
 stdenv.mkDerivation rec {
   pname = "keybase-gui";
   version = "6.2.4"; # Find latest version from https://prerelease.keybase.io/deb/dists/stable/main/binary-amd64/Packages
-  
 
   src = fetchurl {
     url = "https://s3.amazonaws.com/prerelease.keybase.io/linux_binaries/deb/keybase_${version + "-" + versionSuffix}_amd64.deb";
