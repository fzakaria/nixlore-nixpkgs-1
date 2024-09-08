From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libtorrent: 0.13.8-unstable-2024-08-21 -> 0.13.8-unstable-2024-09-01
Date: Sun, 08 Sep 2024 08:19:47 +0000
Message-ID: <340459.patch.dfa720228b18@nixpkgs.nixlore.dev>
In-Reply-To: <340459@nixpkgs.nixlore.dev>
References: <340459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340459/commits/dfa720228b1897fb6502691476ee7557316f4281
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libtorrent/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libtorrent/package.nix b/pkgs/by-name/li/libtorrent/package.nix
index 8ddf214b2a7f..f034d405aa28 100644
--- a/pkgs/by-name/li/libtorrent/package.nix
+++ b/pkgs/by-name/li/libtorrent/package.nix
@@ -15,13 +15,13 @@
 
 stdenv.mkDerivation {
   pname = "rakshasa-libtorrent";
-  version = "0.13.8-unstable-2024-08-21";
+  version = "0.13.8-unstable-2024-09-01";
 
   src = fetchFromGitHub {
     owner = "rakshasa";
     repo = "libtorrent";
-    rev = "96cb7e53f4b9f1bccf722627b9736fab85424082";
-    hash = "sha256-IxQ9YA6i7FBu92oswIcHk4G6lI+uduUzVzCs9v+b5NI=";
+    rev = "ca6eed1c7e7985016689004eaeed2fb2a119e5f8";
+    hash = "sha256-Hu0/T5NG7h+COLoOsfi2Uy0BVUPiEhkMhUhFo/JqZq0=";
   };
 
   nativeBuildInputs = [
