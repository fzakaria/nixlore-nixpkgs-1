From: "danielalvsaaker" <30574112+danielalvsaaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] azurite: 3.31.0 -> 3.33.0
Date: Sun, 10 Nov 2024 16:25:46 +0000
Message-ID: <355012.patch.7fa4330ceba9@nixpkgs.nixlore.dev>
In-Reply-To: <355012@nixpkgs.nixlore.dev>
References: <355012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355012/commits/7fa4330ceba9a65f01533885f670190571f15d28
X-GitHub-Login: danielalvsaaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/az/azurite/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/az/azurite/package.nix b/pkgs/by-name/az/azurite/package.nix
index de63807785f2..bcd118290f78 100644
--- a/pkgs/by-name/az/azurite/package.nix
+++ b/pkgs/by-name/az/azurite/package.nix
@@ -10,16 +10,16 @@
 
 buildNpmPackage rec {
   pname = "azurite";
-  version = "3.31.0";
+  version = "3.33.0";
 
   src = fetchFromGitHub {
     owner = "Azure";
     repo = "Azurite";
     rev = "v${version}";
-    hash = "sha256-WT1eprN6SBnsfITCopybEHCuxrHvKEhdmVs7xL3cUi0=";
+    hash = "sha256-aH9FAT49y4k87lzerQdgLqi+ZlucORQX4w1NBFtEfMw=";
   };
 
-  npmDepsHash = "sha256-+ptjsz2MDIB/aqu4UxkBLCcehtamFdmswNUsHs23LuE=";
+  npmDepsHash = "sha256-jfa04iWz0aOiFD1YkXn5YEXqQcrY+rIDbVmmUaA5sYc=";
 
   nativeBuildInputs = [ pkg-config python3 ];
   buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
