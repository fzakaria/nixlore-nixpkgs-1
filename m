From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] exo: 0-unstable-2024-11-30 -> 0-unstable-2024-12-07
Date: Tue, 10 Dec 2024 12:36:53 +0000
Message-ID: <363899.patch.480908f538c6@nixpkgs.nixlore.dev>
In-Reply-To: <363899@nixpkgs.nixlore.dev>
References: <363899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363899/commits/480908f538c6436aa3a3ca000b259fbebddc1869
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ex/exo/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ex/exo/package.nix b/pkgs/by-name/ex/exo/package.nix
index f76fb70400f4..8426933c6156 100644
--- a/pkgs/by-name/ex/exo/package.nix
+++ b/pkgs/by-name/ex/exo/package.nix
@@ -7,14 +7,14 @@
 }:
 python3Packages.buildPythonApplication {
   pname = "exo";
-  version = "0-unstable-2024-11-30";
+  version = "0-unstable-2024-12-07";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "exo-explore";
     repo = "exo";
-    rev = "fcce9c347404e37921890e85f8d251e17025acc0";
-    hash = "sha256-ROWNhQuAwjKfcEWYWSJTPaksXdxQZ9nOoR7Ft63Kx2A=";
+    rev = "db9de97fa6ecef51d1b7eec6758b55c402da786e";
+    hash = "sha256-1tChxxP8saeBjLsOpL8GYCNyhlXkN2Mg2LruyB3K3/g=";
   };
 
   build-system = with python3Packages; [ setuptools ];
