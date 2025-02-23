From: "emaryn" <197520219+emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] jellyflix: pin to flutter327
Date: Sun, 23 Feb 2025 22:22:29 +0000
Message-ID: <384617.patch.7a5400ad45bd@nixpkgs.nixlore.dev>
In-Reply-To: <384617@nixpkgs.nixlore.dev>
References: <384617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384617/commits/7a5400ad45bd64c5de63dfcde0035b8bcce7e73a
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/je/jellyflix/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/je/jellyflix/package.nix b/pkgs/by-name/je/jellyflix/package.nix
index 281571d67429..5a2b86e90494 100644
--- a/pkgs/by-name/je/jellyflix/package.nix
+++ b/pkgs/by-name/je/jellyflix/package.nix
@@ -1,12 +1,12 @@
 {
   lib,
-  flutter,
+  flutter327,
   fetchFromGitHub,
   makeDesktopItem,
   copyDesktopItems,
   mpv-unwrapped,
 }:
-flutter.buildFlutterApplication rec {
+flutter327.buildFlutterApplication rec {
   pname = "jellyflix";
   version = "1.0.0";
 
