From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] drone-runner-docker: 1.8.3 -> 1.8.4
Date: Wed, 29 Jan 2025 00:52:04 +0000
Message-ID: <377656.patch.ae80d960b0d4@nixpkgs.nixlore.dev>
In-Reply-To: <377656@nixpkgs.nixlore.dev>
References: <377656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377656/commits/ae80d960b0d4916401ef03df678a68e7d1ba4483
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dr/drone-runner-docker/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/dr/drone-runner-docker/package.nix b/pkgs/by-name/dr/drone-runner-docker/package.nix
index 290ca71e3bfd..211a2449fbf9 100644
--- a/pkgs/by-name/dr/drone-runner-docker/package.nix
+++ b/pkgs/by-name/dr/drone-runner-docker/package.nix
@@ -6,13 +6,13 @@
 
 buildGoModule rec {
   pname = "drone-runner-docker";
-  version = "1.8.3";
+  version = "1.8.4";
 
   src = fetchFromGitHub {
     owner = "drone-runners";
     repo = pname;
     tag = "v${version}";
-    sha256 = "sha256-ZoQeCuT5FRhxp/ikB0gkp3QVOQ6OS7ukkz4QanWT9G0=";
+    sha256 = "sha256-xJbmxoyL4Sb6YkkwgysGte44ZBKYHjc5QdYa+b62C/M=";
   };
 
   vendorHash = "sha256-KcNp3VdJ201oxzF0bLXY4xWHqHNz54ZrVSI96cfhU+k=";
