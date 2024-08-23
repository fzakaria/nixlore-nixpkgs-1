From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] s0ix-selftest-tool: 0-unstable-2024-08-13 -> 0-unstable-2024-08-20
Date: Fri, 23 Aug 2024 21:48:34 +0000
Message-ID: <336876.patch.ac9c737961e7@nixpkgs.nixlore.dev>
In-Reply-To: <336876@nixpkgs.nixlore.dev>
References: <336876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336876/commits/ac9c737961e7c3889ad57031c36f0dbf0763862f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/s0/s0ix-selftest-tool/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/s0/s0ix-selftest-tool/package.nix b/pkgs/by-name/s0/s0ix-selftest-tool/package.nix
index bbb142d00e52..fb53e5247108 100644
--- a/pkgs/by-name/s0/s0ix-selftest-tool/package.nix
+++ b/pkgs/by-name/s0/s0ix-selftest-tool/package.nix
@@ -36,13 +36,13 @@ let
 in
 stdenv.mkDerivation {
   pname = "s0ix-selftest-tool";
-  version = "0-unstable-2024-08-13";
+  version = "0-unstable-2024-08-20";
 
   src = fetchFromGitHub {
     owner = "intel";
     repo = "S0ixSelftestTool";
-    rev = "a9fcb3117ff733e7c307bb579c612065b64bf4b7";
-    hash = "sha256-DcXefQPI4VpkeFH/YM899WEZHIs5IfWOWoUuZV6Ew7M=";
+    rev = "73b540d0b15d874ebb462eb3296399d4556aff64";
+    hash = "sha256-p0IxhG0P0G+DQ5UykC+uVlMZUZQwrWG/iiJprdmsLm0=";
   };
 
   # don't use the bundled turbostat binary
