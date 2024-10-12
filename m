From: "Saturn745" <gitcommits.8lvon@passinbox.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] netbird: 0.30.0 -> 0.30.2
Date: Sat, 12 Oct 2024 19:10:20 +0000
Message-ID: <348133.patch.b8c52bad8205@nixpkgs.nixlore.dev>
In-Reply-To: <348133@nixpkgs.nixlore.dev>
References: <348133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348133/commits/b8c52bad8205d3daff23a2b685c3309519e1c9c8
X-GitHub-Login: Saturn745
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/netbirdio/netbird/compare/v0.30.1...0.30.2

Changelog: https://github.com/netbirdio/netbird/releases/tag/v0.30.2
---
 pkgs/tools/networking/netbird/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/networking/netbird/default.nix b/pkgs/tools/networking/netbird/default.nix
index 31214a2295a7..07a1e906dad3 100644
--- a/pkgs/tools/networking/netbird/default.nix
+++ b/pkgs/tools/networking/netbird/default.nix
@@ -31,16 +31,16 @@ let
 in
 buildGoModule rec {
   pname = "netbird";
-  version = "0.30.0";
+  version = "0.30.2";
 
   src = fetchFromGitHub {
     owner = "netbirdio";
     repo = "netbird";
     rev = "v${version}";
-    hash = "sha256-YtKGiF45fNoiYQFTE3NReUaosRGDJOyjfqtc+tBKopI=";
+    hash = "sha256-8PIReuWnD7iMesSWAo6E4J+mWNAa7lHKwBWsCsXUG+E=";
   };
 
-  vendorHash = "sha256-t6kqEmL2lKKYlqxaQ1OsAvB3BSmmyfogghGoE9jw+AI=";
+  vendorHash = "sha256-KScynPcMZ90XZy/N5X3aQfKuVl/JOCJmd8luNxChkZk=";
 
   nativeBuildInputs = [ installShellFiles ] ++ lib.optional ui pkg-config;
 
