From: "Felix Singer" <felixsinger@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gerrit: 3.10.4 -> 3.10.5
Date: Tue, 01 Apr 2025 15:01:59 +0000
Message-ID: <395204.patch.04afa164df9f@nixpkgs.nixlore.dev>
In-Reply-To: <395204@nixpkgs.nixlore.dev>
References: <395204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395204/commits/04afa164df9f8f919663861bf727e60d69b821e0
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Felix Singer <felixsinger@posteo.net>
---
 pkgs/by-name/ge/gerrit/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ge/gerrit/package.nix b/pkgs/by-name/ge/gerrit/package.nix
index a30faeaa842e..36989608a45b 100644
--- a/pkgs/by-name/ge/gerrit/package.nix
+++ b/pkgs/by-name/ge/gerrit/package.nix
@@ -7,11 +7,11 @@
 
 stdenv.mkDerivation rec {
   pname = "gerrit";
-  version = "3.10.4";
+  version = "3.10.5";
 
   src = fetchurl {
     url = "https://gerrit-releases.storage.googleapis.com/gerrit-${version}.war";
-    hash = "sha256-uHeBKOFVid6ik2DGtj23dnVmz1Ch4GVRgbZVJa8thn0=";
+    hash = "sha256-/8WXuYo0TSPnCd8X2nn2osxrahcAKDMuagVKg476AxE=";
   };
 
   buildCommand = ''
