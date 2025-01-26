From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fastd: 22 -> 23
Date: Sun, 26 Jan 2025 13:41:11 +0000
Message-ID: <376968.patch.b6793747c40b@nixpkgs.nixlore.dev>
In-Reply-To: <376968@nixpkgs.nixlore.dev>
References: <376968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376968/commits/b6793747c40b5ccc980ef8374375f7e536ce050f
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/Neoraider/fastd/compare/v22...v23
https://fastd.readthedocs.io/en/stable/releases/v23.html

Fixes: CVE-2025-24356
---
 pkgs/by-name/fa/fastd/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fa/fastd/package.nix b/pkgs/by-name/fa/fastd/package.nix
index d49bdb7e5da3..eec3745e8a81 100644
--- a/pkgs/by-name/fa/fastd/package.nix
+++ b/pkgs/by-name/fa/fastd/package.nix
@@ -16,13 +16,13 @@
 
 stdenv.mkDerivation rec {
   pname = "fastd";
-  version = "22";
+  version = "23";
 
   src = fetchFromGitHub {
     owner = "Neoraider";
     repo = "fastd";
-    rev = "v${version}";
-    sha256 = "0qni32j7d3za9f87m68wq8zgalvfxdrx1zxi6l4x7vvmpcw5nhpq";
+    tag = "v${version}";
+    hash = "sha256-Sz6VEjKziL/w2a4VWFfMPDYvm7UZh5A/NmzP10rJ2r8=";
   };
 
   nativeBuildInputs = [
