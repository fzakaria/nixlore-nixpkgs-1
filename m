From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] kmax: update to new Python framework
Date: Wed, 31 Jan 2024 19:18:16 +0000
Message-ID: <285338.patch.69f2debc286f@nixpkgs.nixlore.dev>
In-Reply-To: <285338@nixpkgs.nixlore.dev>
References: <285338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285338/commits/69f2debc286fc6314796da19f0b41ee14c7ae89b
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/km/kmax/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/km/kmax/package.nix b/pkgs/by-name/km/kmax/package.nix
index 7967dcaf7514..3f1804e34427 100644
--- a/pkgs/by-name/km/kmax/package.nix
+++ b/pkgs/by-name/km/kmax/package.nix
@@ -16,11 +16,11 @@ let
       hash = "sha256-9LAR+1MdT2YjsPAvmSIdiBTqUh5WYdJuREzLYHRMIMw=";
     };
 
-    nativeBuildInputs = with python3Packages; [
+    build-system = with python3Packages; [
       setuptools
     ];
 
-    propagatedBuildInputs = with python3Packages; [
+    dependencies = with python3Packages; [
       packaging
       regex
       requests
