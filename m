From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nu_scripts: 0-unstable-2025-04-07 -> 0-unstable-2025-04-14
Date: Thu, 17 Apr 2025 10:07:17 +0000
Message-ID: <399430.patch.0189ce4ca6ac@nixpkgs.nixlore.dev>
In-Reply-To: <399430@nixpkgs.nixlore.dev>
References: <399430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399430/commits/0189ce4ca6ac2ec3e2192092ff1d7783b8e1ad9f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nu/nu_scripts/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/nu/nu_scripts/package.nix b/pkgs/by-name/nu/nu_scripts/package.nix
index 78018aa4dcc7..ba5531df44c2 100644
--- a/pkgs/by-name/nu/nu_scripts/package.nix
+++ b/pkgs/by-name/nu/nu_scripts/package.nix
@@ -7,13 +7,13 @@
 
 stdenvNoCC.mkDerivation rec {
   pname = "nu_scripts";
-  version = "0-unstable-2025-04-07";
+  version = "0-unstable-2025-04-14";
 
   src = fetchFromGitHub {
     owner = "nushell";
     repo = pname;
-    rev = "b7869a8f337dc64f4d1dbf8f2c7a5833bc3abfbf";
-    hash = "sha256-IoyClULiILl5wPwyf7zzTK5Rb0yEbkVpFRtUSHksrjc=";
+    rev = "c639113adebdf05f25e0e33b833798a6b0c624d4";
+    hash = "sha256-aeYe642070aAvhIES9apQAC/vyj7pnXiQbn7QTYVVlQ=";
   };
 
   installPhase = ''
