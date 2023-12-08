From: "Julia DeMille" <me@jdemille.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/31] tmuxPlugins.fuzzback: unstable-2022-11-21 -> unstable-2024-01-20
Date: Fri, 08 Dec 2023 17:20:08 +0000
Message-ID: <272954.patch.f35c87ac6f6d@nixpkgs.nixlore.dev>
In-Reply-To: <272954@nixpkgs.nixlore.dev>
References: <272954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272954/commits/f35c87ac6f6d404cb2b3188de129d664acd02a86
X-GitHub-Login: judemille
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Julia DeMille <me@jdemille.com>
---
 pkgs/misc/tmux-plugins/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/misc/tmux-plugins/default.nix b/pkgs/misc/tmux-plugins/default.nix
index 07a3c53c3285..12f7d1ca06b9 100644
--- a/pkgs/misc/tmux-plugins/default.nix
+++ b/pkgs/misc/tmux-plugins/default.nix
@@ -280,12 +280,12 @@ in rec {
 
   fuzzback = mkTmuxPlugin {
     pluginName = "fuzzback";
-    version = "unstable-2022-11-21";
+    version = "unstable-2024-01-20";
     src = fetchFromGitHub {
       owner = "roosta";
       repo = "tmux-fuzzback";
-      rev = "bfd9cf0ef1c35488f0080f0c5ca4fddfdd7e18ec";
-      sha256 = "w788xDBkfiLdUVv1oJi0YikFPqVk6LiN6PDfHu8on5E=";
+      rev = "48fa13a2422bab9832543df1c6b4e9c6393e647c";
+      hash = "sha256-T3rHudl9o4AP13Q4poccfXiDg41LRWThFW0r5IZxGjw=";
     };
     nativeBuildInputs = [ pkgs.makeWrapper ];
     postInstall = ''
