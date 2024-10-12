From: "Yaroslav Chvanov" <yaroslav.chvanov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] strawberry: 1.1.2 -> 1.1.3
Date: Sat, 12 Oct 2024 10:22:17 +0000
Message-ID: <348068.patch.99eb3fe18830@nixpkgs.nixlore.dev>
In-Reply-To: <348068@nixpkgs.nixlore.dev>
References: <348068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348068/commits/99eb3fe1883042b302cf316cdcceb5cf80c37dd7
X-GitHub-Login: staticssleever668
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/strawberry/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/audio/strawberry/default.nix b/pkgs/applications/audio/strawberry/default.nix
index 7fedaf3c2fd8..58ac8f60ff1c 100644
--- a/pkgs/applications/audio/strawberry/default.nix
+++ b/pkgs/applications/audio/strawberry/default.nix
@@ -44,13 +44,13 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "strawberry";
-  version = "1.1.2";
+  version = "1.1.3";
 
   src = fetchFromGitHub {
     owner = "jonaski";
     repo = pname;
     rev = version;
-    hash = "sha256-86AMmp8R9/NibTsMFTTFcMeIqZ5x8din9RcBvhGO9xg=";
+    hash = "sha256-yca1BJWhSUVamqSKfvEzU3xbzdR+kwfSs0pyS08oUR0=";
     fetchSubmodules = true;
   };
 
