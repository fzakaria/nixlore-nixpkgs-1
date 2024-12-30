From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tt-rss: 0-unstable-2024-12-20 -> 0-unstable-2024-12-22
Date: Mon, 30 Dec 2024 16:51:52 +0000
Message-ID: <369448.patch.e0057621728c@nixpkgs.nixlore.dev>
In-Reply-To: <369448@nixpkgs.nixlore.dev>
References: <369448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369448/commits/e0057621728c5ed06031d12f9c7cbdab5168b40d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/tt-rss/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/tt-rss/default.nix b/pkgs/servers/tt-rss/default.nix
index 058d8019b4d6..fb7320fa6aec 100644
--- a/pkgs/servers/tt-rss/default.nix
+++ b/pkgs/servers/tt-rss/default.nix
@@ -8,12 +8,12 @@
 
 stdenv.mkDerivation rec {
   pname = "tt-rss";
-  version = "0-unstable-2024-12-20";
+  version = "0-unstable-2024-12-22";
 
   src = fetchgit {
     url = "https://git.tt-rss.org/fox/tt-rss.git";
-    rev = "7b727156780236cb639c52e45d07cc80c1f2b0d3";
-    hash = "sha256-b3z1cfM0El6yW7sCq8FSoN0sNa07HA4zLSUrEFX8ICM=";
+    rev = "fc89d2e6333d6d828f2b07a53be53677caf3d638";
+    hash = "sha256-z+sWplOExqtkWPEBJ+WOb4CPDX1iLj14KwrGSojFp0A=";
   };
 
   installPhase = ''
