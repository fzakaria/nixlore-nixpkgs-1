From: "Thomas Singer" <tmssngr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] [release-24.11] smartgithg: 23.1.3 -> 23.1.5
Date: Fri, 04 Apr 2025 08:57:45 +0000
Message-ID: <395968.patch.1e32081b91b2@nixpkgs.nixlore.dev>
In-Reply-To: <395968@nixpkgs.nixlore.dev>
References: <395968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395968/commits/1e32081b91b207927479724acc51dadf77b57ba2
X-GitHub-Login: tmssngr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sm/smartgithg/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sm/smartgithg/package.nix b/pkgs/by-name/sm/smartgithg/package.nix
index df3322024973..b431ffab8156 100644
--- a/pkgs/by-name/sm/smartgithg/package.nix
+++ b/pkgs/by-name/sm/smartgithg/package.nix
@@ -16,13 +16,13 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "smartgithg";
-  version = "23.1.3";
+  version = "23.1.5";
 
   src = fetchurl {
-    url = "https://www.syntevo.com/downloads/smartgit/smartgit-linux-${
+    url = "https://www.syntevo.com/downloads/smartgit/archive/smartgit-linux-${
       builtins.replaceStrings [ "." ] [ "_" ] version
     }.tar.gz";
-    hash = "sha256-UvdHr1L5MYwl7eT1BVS/M8Ydtw8VjDG+QuqMW0Q5La4=";
+    hash = "sha256-OYmiDbmhUBWte27xn6LVEI+DrcOkqYOPnS8omswLfH8=";
   };
 
   nativeBuildInputs = [ wrapGAppsHook3 ];
