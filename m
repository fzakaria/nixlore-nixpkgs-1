From: "musjj" <72612857+musjj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/10] mozc: rename ibus-mozc -> mozc
Date: Sat, 05 Oct 2024 14:26:57 +0000
Message-ID: <346680.patch.c46f9d2a3c94@nixpkgs.nixlore.dev>
In-Reply-To: <346680@nixpkgs.nixlore.dev>
References: <346680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346680/commits/c46f9d2a3c94f18671f1a2367161aa06a49bbf79
X-GitHub-Login: musjj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This package can be consumed and used by not just ibus, but by many
other packages/tools, so it should have a more generic name.
---
 pkgs/by-name/mo/mozc/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/mo/mozc/package.nix b/pkgs/by-name/mo/mozc/package.nix
index b374329d23ff..a1b0e804f452 100644
--- a/pkgs/by-name/mo/mozc/package.nix
+++ b/pkgs/by-name/mo/mozc/package.nix
@@ -17,7 +17,7 @@ let
   ut-dictionary = merge-ut-dictionaries.override { inherit dictionaries; };
 in
 buildBazelPackage rec {
-  pname = "ibus-mozc";
+  pname = "mozc";
   version = "2.30.5544.102";
 
   src = fetchFromGitHub {
