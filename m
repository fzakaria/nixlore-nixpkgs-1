From: "K.B.Dharun Krishna" <kbdharunkrishna@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tldr: 1.6.0 -> 1.6.1
Date: Wed, 13 Dec 2023 14:01:34 +0000
Message-ID: <273978.patch.66c58274f430@nixpkgs.nixlore.dev>
In-Reply-To: <273978@nixpkgs.nixlore.dev>
References: <273978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273978/commits/66c58274f430c7cb3474826f381a066c768fad58
X-GitHub-Login: kbdharun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/tldr-pages/tldr-c-client/releases/tag/v1.6.1
---
 pkgs/tools/misc/tldr/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/misc/tldr/default.nix b/pkgs/tools/misc/tldr/default.nix
index 3d9655f114dc..0d4df99a952d 100644
--- a/pkgs/tools/misc/tldr/default.nix
+++ b/pkgs/tools/misc/tldr/default.nix
@@ -2,13 +2,13 @@
 
 stdenv.mkDerivation rec {
   pname = "tldr";
-  version = "1.6.0";
+  version = "1.6.1";
 
   src = fetchFromGitHub {
     owner = "tldr-pages";
     repo = "tldr-c-client";
     rev = "v${version}";
-    sha256 = "sha256-9pBMo+t/44tuT/CisS0w60KaKXjPfNTMr2v6Ftjaf1k=";
+    sha256 = "sha256-1L9frURnzfq0XvPBs8D+hBikybAw8qkb0DyZZtkZleY=";
   };
 
   buildInputs = [ curl libzip ];
