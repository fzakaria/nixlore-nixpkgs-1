From: "Trim21" <trim21.me@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rtorrent: 0.10.0-unstable-2024-12-06 -> 0.10.0-unstable-2024-12-15
Date: Tue, 17 Dec 2024 19:24:13 +0000
Message-ID: <365972.patch.8bcae4821d89@nixpkgs.nixlore.dev>
In-Reply-To: <365972@nixpkgs.nixlore.dev>
References: <365972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365972/commits/8bcae4821d89cff4569867d83880e048e271e834
X-GitHub-Login: trim21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rt/rtorrent/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/rt/rtorrent/package.nix b/pkgs/by-name/rt/rtorrent/package.nix
index 5afa2ced4c56..ba6dcb377225 100644
--- a/pkgs/by-name/rt/rtorrent/package.nix
+++ b/pkgs/by-name/rt/rtorrent/package.nix
@@ -21,13 +21,13 @@
 
 stdenv.mkDerivation rec {
   pname = "rakshasa-rtorrent";
-  version = "0.10.0-unstable-2024-12-06";
+  version = "0.10.0-unstable-2024-12-15";
 
   src = fetchFromGitHub {
     owner = "rakshasa";
     repo = "rtorrent";
-    rev = "5a200f5d8f8bc8ed28dfc948321451585f724b15";
-    hash = "sha256-RLFOHJLpt7xkrEvYwEBWs5wQRThrK1N2olI64p2TPeA=";
+    rev = "b8cb828d963719565528573123bb08b72cd50928";
+    hash = "sha256-nvyRRmZRdyRAazGAFqHDK+zME9bSkp+LwW9Na4M8+L0=";
   };
 
   outputs = [
