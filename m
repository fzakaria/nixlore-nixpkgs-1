From: "Pavel Sobolev" <paveloom@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mold: 2.3.3 -> 2.4.0
Date: Thu, 30 Nov 2023 08:22:04 +0000
Message-ID: <271140.patch.6755e47637ae@nixpkgs.nixlore.dev>
In-Reply-To: <271140@nixpkgs.nixlore.dev>
References: <271140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271140/commits/6755e47637aef2302102457eaa6e0223cf9972a1
X-GitHub-Login: paveloom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/mold/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/mold/default.nix b/pkgs/development/tools/mold/default.nix
index d8edce696a78..a5ac2dd3380c 100644
--- a/pkgs/development/tools/mold/default.nix
+++ b/pkgs/development/tools/mold/default.nix
@@ -23,13 +23,13 @@
 
 stdenv.mkDerivation rec {
   pname = "mold";
-  version = "2.3.3";
+  version = "2.4.0";
 
   src = fetchFromGitHub {
     owner = "rui314";
     repo = "mold";
     rev = "v${version}";
-    hash = "sha256-YXFfjJp4dSxzEyAtrEi/ONQZKD7QAU/MZ62l4QCcbwE=";
+    hash = "sha256-ufqTbY59AI1MrY/vrsDg5a4WEVz9IFTdgl1GHMw9HGc=";
   };
 
   nativeBuildInputs = [
