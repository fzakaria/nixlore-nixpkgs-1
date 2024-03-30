From: "naturecodevoid" <44983869+naturecodevoid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] correct hash
Date: Sat, 30 Mar 2024 05:15:05 +0000
Message-ID: <300169.patch.1e14f151854e@nixpkgs.nixlore.dev>
In-Reply-To: <300169@nixpkgs.nixlore.dev>
References: <300169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300169/commits/1e14f151854e0c6167280310bdb4dacac16a789a
X-GitHub-Login: amsam0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/kivy/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/kivy/default.nix b/pkgs/development/python-modules/kivy/default.nix
index 95d2081eeef3..b7f96794a6c1 100644
--- a/pkgs/development/python-modules/kivy/default.nix
+++ b/pkgs/development/python-modules/kivy/default.nix
@@ -17,7 +17,7 @@ buildPythonPackage rec {
     owner = "kivy";
     repo = "kivy";
     rev = version;
-    hash = "sha256-QJ490vjpEj/JSE9OzSvDpkCruaTFdlThUHIEAMm0BZ4";
+    hash = "sha256-QJ490vjpEj/JSE9OzSvDpkCruaTFdlThUHIEAMm0BZ4=";
   };
 
   nativeBuildInputs = [
