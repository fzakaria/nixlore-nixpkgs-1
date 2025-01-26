From: "Tom Herbers" <mail@tomherbers.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fastd: 22 -> 23
Date: Sun, 26 Jan 2025 14:45:09 +0000
Message-ID: <376992.patch.b5e6a323e260@nixpkgs.nixlore.dev>
In-Reply-To: <376992@nixpkgs.nixlore.dev>
References: <376992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376992/commits/b5e6a323e260abdc33791bb05092d964a45ea1a0
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also adjusted the owner name. Same person and account, just a new nick.

Release Notes: https://fastd.readthedocs.io/en/stable/releases/v23.html

(cherry picked from commit 95abe137a9641f86ea2530812a76eedfc8266157)
---
 pkgs/by-name/fa/fastd/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fa/fastd/package.nix b/pkgs/by-name/fa/fastd/package.nix
index 7ed227dc1fcb..bb883d23549e 100644
--- a/pkgs/by-name/fa/fastd/package.nix
+++ b/pkgs/by-name/fa/fastd/package.nix
@@ -16,13 +16,13 @@
 
 stdenv.mkDerivation rec {
   pname = "fastd";
-  version = "22";
+  version = "23";
 
   src = fetchFromGitHub {
-    owner = "Neoraider";
+    owner = "neocturne";
     repo = "fastd";
     rev = "v${version}";
-    sha256 = "0qni32j7d3za9f87m68wq8zgalvfxdrx1zxi6l4x7vvmpcw5nhpq";
+    sha256 = "sha256-Sz6VEjKziL/w2a4VWFfMPDYvm7UZh5A/NmzP10rJ2r8=";
   };
 
   nativeBuildInputs = [
