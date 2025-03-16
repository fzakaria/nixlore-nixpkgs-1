From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tt-rss: 0-unstable-2025-02-26 -> 0-unstable-2025-03-14
Date: Sun, 16 Mar 2025 04:58:49 +0000
Message-ID: <390297.patch.b2676ad62a7b@nixpkgs.nixlore.dev>
In-Reply-To: <390297@nixpkgs.nixlore.dev>
References: <390297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390297/commits/b2676ad62a7b53fe43fe907bf8d0e6fac9042b5b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/tt-rss/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/tt-rss/default.nix b/pkgs/servers/tt-rss/default.nix
index 7196fb61a211..105812d93537 100644
--- a/pkgs/servers/tt-rss/default.nix
+++ b/pkgs/servers/tt-rss/default.nix
@@ -8,12 +8,12 @@
 
 stdenv.mkDerivation rec {
   pname = "tt-rss";
-  version = "0-unstable-2025-02-26";
+  version = "0-unstable-2025-03-14";
 
   src = fetchgit {
     url = "https://git.tt-rss.org/fox/tt-rss.git";
-    rev = "532570ca17f1120a4bfc07195080e5e6a3c469fd";
-    hash = "sha256-eu0YfIwghuTETsYA3Lrs4LmK95gxxhFUZV/tEZHPo1U=";
+    rev = "28cb97ddc5834ce8cfe24602a293b90348851495";
+    hash = "sha256-l4aGTxL9d+go9R7cn14XOoOr8JTrJSScgDIIHGvaB9Q=";
   };
 
   installPhase = ''
