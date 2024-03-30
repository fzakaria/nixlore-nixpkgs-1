From: "naturecodevoid" <44983869+naturecodevoid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] Sort propagatedBuildInputs
Date: Sat, 30 Mar 2024 05:15:06 +0000
Message-ID: <300169.patch.a7a66ff0ebdc@nixpkgs.nixlore.dev>
In-Reply-To: <300169@nixpkgs.nixlore.dev>
References: <300169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300169/commits/a7a66ff0ebdcbb381ed3de30d1f0c1d441fdfe46
X-GitHub-Login: amsam0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/kivy/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/kivy/default.nix b/pkgs/development/python-modules/kivy/default.nix
index b7f96794a6c1..1dcfdb6c2563 100644
--- a/pkgs/development/python-modules/kivy/default.nix
+++ b/pkgs/development/python-modules/kivy/default.nix
@@ -49,10 +49,10 @@ buildPythonPackage rec {
 
   propagatedBuildInputs = [
     kivy-garden
+    packaging
     pillow
     pygments
     requests
-    packaging
   ];
 
   KIVY_NO_CONFIG = 1;
