From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sqlitecpp: 3.3.2 -> 3.3.3
Date: Tue, 20 May 2025 20:45:41 +0000
Message-ID: <409190.patch.53a13495bb6a@nixpkgs.nixlore.dev>
In-Reply-To: <409190@nixpkgs.nixlore.dev>
References: <409190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409190/commits/53a13495bb6adfefd195a6eb42d9a4fc2e5152b0
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes: https://github.com/SRombauts/SQLiteCpp/releases/tag/3.3.3
---
 pkgs/by-name/sq/sqlitecpp/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sq/sqlitecpp/package.nix b/pkgs/by-name/sq/sqlitecpp/package.nix
index e1dcac1598de..acc141ffb42b 100644
--- a/pkgs/by-name/sq/sqlitecpp/package.nix
+++ b/pkgs/by-name/sq/sqlitecpp/package.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "sqlitecpp";
-  version = "3.3.2";
+  version = "3.3.3";
 
   src = fetchFromGitHub {
     owner = "SRombauts";
     repo = "sqlitecpp";
     rev = finalAttrs.version;
-    sha256 = "sha256-rsVFk4FsonrwpBd3TonkxilwWeOBocH8AyeB+71OBdI=";
+    hash = "sha256-RSNJGfvIvNfk+/Awzh06tDi/TA5Wc35X8ya0X5mP9IE=";
   };
 
   nativeBuildInputs = [
