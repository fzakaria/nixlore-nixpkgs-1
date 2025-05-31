From: "Chan Siu Man" <siuman.chan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] docbook2x: add `opensp` to `nativeBuildInputs`
Date: Sat, 31 May 2025 18:38:52 +0000
Message-ID: <412736.patch.35555260d622@nixpkgs.nixlore.dev>
In-Reply-To: <412736@nixpkgs.nixlore.dev>
References: <412736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412736/commits/35555260d6228d82941ae89c902c9fde3d553e1f
X-GitHub-Login: Chan-Siu-Man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes https://github.com/NixOS/nixpkgs/issues/412735 and hence https://github.com/NixOS/nixpkgs/issues/408662.
---
 pkgs/by-name/do/docbook2x/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/do/docbook2x/package.nix b/pkgs/by-name/do/docbook2x/package.nix
index e266b8835ee1..6c06d1ccb781 100644
--- a/pkgs/by-name/do/docbook2x/package.nix
+++ b/pkgs/by-name/do/docbook2x/package.nix
@@ -36,6 +36,7 @@ stdenv.mkDerivation rec {
     texinfo
     libxslt
     iconv
+    opensp
   ];
   buildInputs =
     [
