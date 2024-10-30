From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] atproto-goat: 0-unstable-2024-10-08 -> 0-unstable-2024-10-29
Date: Wed, 30 Oct 2024 14:06:36 +0000
Message-ID: <352383.patch.cbf90379d11f@nixpkgs.nixlore.dev>
In-Reply-To: <352383@nixpkgs.nixlore.dev>
References: <352383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352383/commits/cbf90379d11f7f535fda6c7a8f6c442cf3dd1418
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/at/atproto-goat/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/at/atproto-goat/package.nix b/pkgs/by-name/at/atproto-goat/package.nix
index 0874fe7f103a..b2ba3474d212 100644
--- a/pkgs/by-name/at/atproto-goat/package.nix
+++ b/pkgs/by-name/at/atproto-goat/package.nix
@@ -7,13 +7,13 @@
 
 buildGoModule rec {
   pname = "atproto-goat";
-  version = "0-unstable-2024-10-08";
+  version = "0-unstable-2024-10-29";
 
   src = fetchFromGitHub {
     owner = "bluesky-social";
     repo = "indigo";
-    rev = "06bacb465af714feb77609566aba15ab1ed41e24";
-    hash = "sha256-wWsE3sAGZQmOBVqTgy4RjoU8zmtuvyQIj9DjwSbtmKw=";
+    rev = "983ce4a481a32a3eb2944c4c76e885d0f6006f83";
+    hash = "sha256-Jo3pI4uRyKh3yV03ijOcg+Uyu75Spmy/VS116MVgleU=";
   };
 
   postPatch = ''
