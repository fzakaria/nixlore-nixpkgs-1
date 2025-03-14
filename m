From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] simgrid: 3.36 -> 4.0
Date: Fri, 14 Mar 2025 04:17:57 +0000
Message-ID: <389723.patch.45648505ab07@nixpkgs.nixlore.dev>
In-Reply-To: <389723@nixpkgs.nixlore.dev>
References: <389723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389723/commits/45648505ab079c21ec3d283d991415e814adff1c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/simgrid/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/si/simgrid/package.nix b/pkgs/by-name/si/simgrid/package.nix
index 5899a6fbf462..7f11dfd3ad90 100644
--- a/pkgs/by-name/si/simgrid/package.nix
+++ b/pkgs/by-name/si/simgrid/package.nix
@@ -31,14 +31,14 @@
 
 stdenv.mkDerivation rec {
   pname = "simgrid";
-  version = "3.36";
+  version = "4.0";
 
   src = fetchFromGitLab {
     domain = "framagit.org";
     owner = "simgrid";
     repo = "simgrid";
     rev = "v${version}";
-    sha256 = "sha256-7w4ObbMem1Y8Lh9MOcdCSEktTDRkvVKmKlS9adm15oE=";
+    sha256 = "sha256-wRyUeXx8mvrwBLoj8nHNdjJuUjYfWoXuZS1+E7lmCLc=";
   };
 
   propagatedBuildInputs = [ boost ];
