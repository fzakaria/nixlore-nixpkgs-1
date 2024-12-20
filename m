From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tt-rss: 0-unstable-2024-11-04 -> 0-unstable-2024-12-20
Date: Fri, 20 Dec 2024 12:39:29 +0000
Message-ID: <366795.patch.5df9852ab27d@nixpkgs.nixlore.dev>
In-Reply-To: <366795@nixpkgs.nixlore.dev>
References: <366795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366795/commits/5df9852ab27d45979c15ce36485e873b78b7b87b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/tt-rss/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/tt-rss/default.nix b/pkgs/servers/tt-rss/default.nix
index b1b0c1d68527..058d8019b4d6 100644
--- a/pkgs/servers/tt-rss/default.nix
+++ b/pkgs/servers/tt-rss/default.nix
@@ -8,12 +8,12 @@
 
 stdenv.mkDerivation rec {
   pname = "tt-rss";
-  version = "0-unstable-2024-11-04";
+  version = "0-unstable-2024-12-20";
 
   src = fetchgit {
     url = "https://git.tt-rss.org/fox/tt-rss.git";
-    rev = "42ebdb027ec249fb8e693c41d7ee80ecdc68d6ec";
-    hash = "sha256-QN7CwUufQSFlFde0NebO/kOYtEZCyL0ut+CNEpJMIMA=";
+    rev = "7b727156780236cb639c52e45d07cc80c1f2b0d3";
+    hash = "sha256-b3z1cfM0El6yW7sCq8FSoN0sNa07HA4zLSUrEFX8ICM=";
   };
 
   installPhase = ''
