From: "linsui" <36977733+linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] amberol: 2024.1 -> 2024.2
Date: Mon, 28 Oct 2024 06:31:18 +0000
Message-ID: <351816.patch.011714d0f330@nixpkgs.nixlore.dev>
In-Reply-To: <351816@nixpkgs.nixlore.dev>
References: <351816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351816/commits/011714d0f3303e21f73fc6f1d4fff751221062b3
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/am/amberol/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/am/amberol/package.nix b/pkgs/by-name/am/amberol/package.nix
index ba530618be91..3218d9624925 100644
--- a/pkgs/by-name/am/amberol/package.nix
+++ b/pkgs/by-name/am/amberol/package.nix
@@ -22,20 +22,20 @@
 
 stdenv.mkDerivation rec {
   pname = "amberol";
-  version = "2024.1";
+  version = "2024.2";
 
   src = fetchFromGitLab {
     domain = "gitlab.gnome.org";
     owner = "World";
     repo = "amberol";
     rev = version;
-    hash = "sha256-WuyvTgh9Qc5WcgEssxkytwQpSACd82l5WKeMD0NFOp8=";
+    hash = "sha256-FK0TJFjknEFraY8T+PQ/ABiid36kEYIEhekgyx0y3aI=";
   };
 
   cargoDeps = rustPlatform.fetchCargoTarball {
     inherit src;
     name = "amberol-${version}";
-    hash = "sha256-C1ENyNUpgwGlZus/zIWD1mUrmWT9L0fH/1T4QaIxGJw=";
+    hash = "sha256-9YRd1iOh+l+Jy8eSwJP6pxonEofBkMpFqb+JAAFDbCA=";
   };
 
   postPatch = ''
