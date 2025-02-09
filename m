From: "arminius-smh" <armin@sprejz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kora-icon-theme: 1.6.2 -> 1.6.3
Date: Sun, 09 Feb 2025 23:09:37 +0000
Message-ID: <380754.patch.33e74519c613@nixpkgs.nixlore.dev>
In-Reply-To: <380754@nixpkgs.nixlore.dev>
References: <380754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380754/commits/33e74519c6132dfa18005d6d2118f548a2dce8cc
X-GitHub-Login: arminius-smh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/icons/kora-icon-theme/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/data/icons/kora-icon-theme/default.nix b/pkgs/data/icons/kora-icon-theme/default.nix
index 486f06b614b0..549f77485c56 100644
--- a/pkgs/data/icons/kora-icon-theme/default.nix
+++ b/pkgs/data/icons/kora-icon-theme/default.nix
@@ -10,13 +10,13 @@
 
 stdenvNoCC.mkDerivation rec  {
   pname = "kora-icon-theme";
-  version = "1.6.2";
+  version = "1.6.3";
 
   src = fetchFromGitHub  {
     owner = "bikass";
     repo = "kora";
     rev = "v${version}";
-    sha256 = "sha256-FBUOmiw3Ak1QVUrpj0+pfFqG/oKNnEXMRNlVKVNzK2I=";
+    sha256 = "sha256-miVtdEmlW4BTQ4wNASISQcn+XqHF40nLXLwkxS2TYbE=";
   };
 
   nativeBuildInputs = [
