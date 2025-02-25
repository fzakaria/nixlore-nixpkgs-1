From: "Ben Darwin" <bcdarwin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] elmerfem: unstable-2023-09-18 -> unstable-2025-04-25
Date: Tue, 25 Feb 2025 18:36:06 +0000
Message-ID: <385080.patch.e18ef14bec30@nixpkgs.nixlore.dev>
In-Reply-To: <385080@nixpkgs.nixlore.dev>
References: <385080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385080/commits/e18ef14bec309698751cf3fb3147f9ecf04629c5
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/el/elmerfem/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/el/elmerfem/package.nix b/pkgs/by-name/el/elmerfem/package.nix
index 69f74962be25..87a43771b73d 100644
--- a/pkgs/by-name/el/elmerfem/package.nix
+++ b/pkgs/by-name/el/elmerfem/package.nix
@@ -20,13 +20,13 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "elmerfem";
-  version = "unstable-2023-09-18";
+  version = "unstable-2025-04-25";
 
   src = fetchFromGitHub {
     owner = "elmercsc";
     repo = "elmerfem";
-    rev = "0fcced06f91c93f44557efd6a5f10b2da5c7066c";
-    hash = "sha256-UuARDYW7D3a4dB6I86s2Ed5ecQxc+Y/es3YIeF2VyTc=";
+    rev = "3d195587c8ac0d495151eadb7c540dcd81418af6";
+    hash = "sha256-xlCgAuij1plg6wK8vzzLqucl2YOqUSPyAYk9o3T7Atk=";
   };
 
   hardeningDisable = [ "format" ];
