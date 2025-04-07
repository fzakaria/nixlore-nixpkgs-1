From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tt-rss: 0-unstable-2025-03-19 -> 0-unstable-2025-04-17
Date: Mon, 07 Apr 2025 02:44:23 +0000
Message-ID: <396713.patch.dbe361baff3b@nixpkgs.nixlore.dev>
In-Reply-To: <396713@nixpkgs.nixlore.dev>
References: <396713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396713/commits/dbe361baff3b48a8dc598818fcd7b1ea314e7c67
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tt/tt-rss/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tt/tt-rss/package.nix b/pkgs/by-name/tt/tt-rss/package.nix
index 49c175446089..8440b319dad4 100644
--- a/pkgs/by-name/tt/tt-rss/package.nix
+++ b/pkgs/by-name/tt/tt-rss/package.nix
@@ -8,12 +8,12 @@
 
 stdenv.mkDerivation rec {
   pname = "tt-rss";
-  version = "0-unstable-2025-03-19";
+  version = "0-unstable-2025-04-17";
 
   src = fetchgit {
     url = "https://git.tt-rss.org/fox/tt-rss.git";
-    rev = "5dcb8db933f1e49526137a55638d26f4d8d2d182";
-    hash = "sha256-8iHWrfyV2Gm4P91E/1Y8Z58Um4r5a1mwJ1Y7vNYpIM8=";
+    rev = "be82663ac9b59de8a135178a519efe9f7ebae213";
+    hash = "sha256-bZrmOOFB5HhiWsV6wWfqv3/wW4rf/05AX7qU+v1IBFE=";
   };
 
   installPhase = ''
