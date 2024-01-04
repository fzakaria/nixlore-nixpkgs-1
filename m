From: "Stuart MacDonald" <stuart.macd@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] keybase-gui: update to 6.2.4
Date: Thu, 04 Jan 2024 23:05:35 +0000
Message-ID: <278795.patch.f8f7c65bfae6@nixpkgs.nixlore.dev>
In-Reply-To: <278795@nixpkgs.nixlore.dev>
References: <278795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278795/commits/f8f7c65bfae68f99f7fe1aa724408a82799597ee
X-GitHub-Login: stuzenz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/keybase/gui.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/security/keybase/gui.nix b/pkgs/tools/security/keybase/gui.nix
index c7e698b22e6b..dc7cfc4408f6 100644
--- a/pkgs/tools/security/keybase/gui.nix
+++ b/pkgs/tools/security/keybase/gui.nix
@@ -15,7 +15,7 @@ stdenv.mkDerivation rec {
   src = fetchurl {
     url = "https://s3.amazonaws.com/prerelease.keybase.io/linux_binaries/deb/keybase_${version + "-" + versionSuffix}_amd64.deb";
     # hash = "sha256-X3BJksdddTdxeUqVjzcq3cDRGRqmaYE7Z+eXtHoqbkg=";
-    hash = "5f219bf45f37cfcf8e4a3c4e68ee64fa1daa218efca1f4bf65f4d7922e781394";
+    hash = "sha256-5f219bf45f37cfcf8e4a3c4e68ee64fa1daa218efca1f4bf65f4d7922e781394";
   };
 
   nativeBuildInputs = [
