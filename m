From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ytree: 2.05 -> 2.06
Date: Fri, 01 Dec 2023 14:55:43 +0000
Message-ID: <271460.patch.455e9c22832c@nixpkgs.nixlore.dev>
In-Reply-To: <271460@nixpkgs.nixlore.dev>
References: <271460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271460/commits/455e9c22832c536f65dcb4ae14cd78996f272cb2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/file-managers/ytree/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/file-managers/ytree/default.nix b/pkgs/applications/file-managers/ytree/default.nix
index 4ba320919ef3..a99fd2f42c9c 100644
--- a/pkgs/applications/file-managers/ytree/default.nix
+++ b/pkgs/applications/file-managers/ytree/default.nix
@@ -6,11 +6,11 @@
 
 stdenv.mkDerivation rec {
   pname = "ytree";
-  version = "2.05";
+  version = "2.06";
 
   src = fetchurl {
     url = "https://han.de/~werner/${pname}-${version}.tar.gz";
-    sha256 = "sha256-jPixUeSRO1t/epHf/VxzBhBqQkd+xE5x1ix19mq2Glc=";
+    sha256 = "sha256-QRqI779ZnnytVUC7A7Zt0zyWexRwBnp+CVQcNvnvWeY=";
   };
 
   buildInputs = [
