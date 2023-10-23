From: =?utf-8?q?Ga=C3=ABl_Reyrol?= <me@gaelreyrol.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sozu: 0.15.6 -> 0.15.7
Date: Mon, 23 Oct 2023 08:11:06 +0000
Message-ID: <262877.patch.0d012bccddfc@nixpkgs.nixlore.dev>
In-Reply-To: <262877@nixpkgs.nixlore.dev>
References: <262877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262877/commits/0d012bccddfc2c1fc35debb77264b9b6f2abe0c2
X-GitHub-Login: gaelreyrol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/sozu/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/sozu/default.nix b/pkgs/servers/sozu/default.nix
index a41de7bebc8b..30581f85dde0 100644
--- a/pkgs/servers/sozu/default.nix
+++ b/pkgs/servers/sozu/default.nix
@@ -11,16 +11,16 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "sozu";
-  version = "0.15.6";
+  version = "0.15.7";
 
   src = fetchFromGitHub {
     owner = "sozu-proxy";
     repo = pname;
     rev = version;
-    hash = "sha256-8JvSVqU8JSf7VrHYxKTZWsX59gMW7eRg4WHrvemhUNU=";
+    hash = "sha256-WgmU3vJkBHWRVV1ARq3AgqNjDI+pzAMLG0RvXhKjWvw=";
   };
 
-  cargoHash = "sha256-f4tteNovor8/YS71SbpD0GlHXEHfLmZmOLxn8impRj8=";
+  cargoHash = "sha256-hhNw+BinJtNLhL2b1rGGQqrBrDQVKMjZ2ts/cmAmH7M=";
 
   nativeBuildInputs = [ protobuf ];
 
