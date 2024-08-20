From: "Benjamin LeBrun" <17264415+bglebrun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] Updated package hash
Date: Tue, 20 Aug 2024 06:34:49 +0000
Message-ID: <336005.patch.4ca945b87499@nixpkgs.nixlore.dev>
In-Reply-To: <336005@nixpkgs.nixlore.dev>
References: <336005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336005/commits/4ca945b874992c9ca14201e5b71661c29abd35b9
X-GitHub-Login: bglebrun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/multiviewer-for-f1/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/video/multiviewer-for-f1/default.nix b/pkgs/applications/video/multiviewer-for-f1/default.nix
index 4bd2be5c6c91..7f09e4c1a2cf 100644
--- a/pkgs/applications/video/multiviewer-for-f1/default.nix
+++ b/pkgs/applications/video/multiviewer-for-f1/default.nix
@@ -32,7 +32,7 @@ stdenvNoCC.mkDerivation rec {
 
   src = fetchurl {
     url = "https://releases.multiviewer.dev/download/${id}/multiviewer-for-f1_${version}_amd64.deb";
-    sha256 = "sha256-V1+kMgfbgDS47YNIotmzrh2Hry5pvdQvrzWwuKJY1oM=";
+    sha256 = "sha256-aDkuv4Zn2T/jS7rMRz6aR+110mfWgnkUJfx0LLP+Txg=";
   };
 
   nativeBuildInputs = [
