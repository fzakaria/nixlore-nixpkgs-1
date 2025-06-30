From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openrw: 0-unstable-2025-01-09 -> 0-unstable-2025-06-18
Date: Mon, 30 Jun 2025 01:20:02 +0000
Message-ID: <421150.patch.bc796f747b40@nixpkgs.nixlore.dev>
In-Reply-To: <421150@nixpkgs.nixlore.dev>
References: <421150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421150/commits/bc796f747b40d5cf8df5db29f2bdd28910a300c8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openrw/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/op/openrw/package.nix b/pkgs/by-name/op/openrw/package.nix
index 8a17cc5f6e20..9b847782b465 100644
--- a/pkgs/by-name/op/openrw/package.nix
+++ b/pkgs/by-name/op/openrw/package.nix
@@ -23,15 +23,15 @@
 }:
 
 stdenv.mkDerivation {
-  version = "0-unstable-2025-01-09";
+  version = "0-unstable-2025-06-18";
   pname = "openrw";
 
   src = fetchFromGitHub {
     owner = "rwengine";
     repo = "openrw";
-    rev = "556cdfbbf1fb5b3ddef5e43f36e97976be0252fc";
+    rev = "5c5f266b71aa55aeec8cb4d823f19e7c4348f3bd";
     fetchSubmodules = true;
-    hash = "sha256-NYn89KGMITccVdqGo7NUS45HxXGurR9QDbVKEagjFqk=";
+    hash = "sha256-2fQQL0JoV8YukU+VW2iWS4DpBi1j361SfiXRHRmocRg=";
   };
 
   postPatch = lib.optional (stdenv.cc.isClang && (lib.versionAtLeast stdenv.cc.version "9")) ''
