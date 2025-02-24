From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] liblc3: 1.1.2 -> 1.1.3
Date: Mon, 24 Feb 2025 07:15:19 +0000
Message-ID: <384694.patch.0a8e3a0b656a@nixpkgs.nixlore.dev>
In-Reply-To: <384694@nixpkgs.nixlore.dev>
References: <384694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384694/commits/0a8e3a0b656a92fd485f5345840ffac45f845412
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes: https://github.com/google/liblc3/releases/tag/v1.1.3
---
 pkgs/by-name/li/liblc3/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/liblc3/package.nix b/pkgs/by-name/li/liblc3/package.nix
index 8ab037e596bb..4428d1e5220b 100644
--- a/pkgs/by-name/li/liblc3/package.nix
+++ b/pkgs/by-name/li/liblc3/package.nix
@@ -8,7 +8,7 @@
 
 let
   name = "liblc3";
-  version = "1.1.2";
+  version = "1.1.3";
 in
 stdenv.mkDerivation {
   pname = name;
@@ -18,7 +18,7 @@ stdenv.mkDerivation {
     owner = "google";
     repo = "liblc3";
     rev = "v${version}";
-    sha256 = "sha256-OWuj68+YztIh/dPvwqjW7ch7Ph3aiEIDvO9rMkVIrQ8=";
+    sha256 = "sha256-4KsvCQ1JZaj0yCT7En7ZcNk0rA8LyDwwcSga2IoVd6A=";
   };
 
   outputs = [
