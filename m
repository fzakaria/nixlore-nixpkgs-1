From: "x123" <x123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] narsil: add changelog
Date: Thu, 11 Jul 2024 17:11:12 +0000
Message-ID: <326350.patch.3695eebfd4cb@nixpkgs.nixlore.dev>
In-Reply-To: <326350@nixpkgs.nixlore.dev>
References: <326350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326350/commits/3695eebfd4cbfab1f58f4d0ee12e317cc33fe938
X-GitHub-Login: x123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/na/narsil/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/na/narsil/package.nix b/pkgs/by-name/na/narsil/package.nix
index 465766da6fb2..d5214dbfd751 100644
--- a/pkgs/by-name/na/narsil/package.nix
+++ b/pkgs/by-name/na/narsil/package.nix
@@ -43,6 +43,7 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/NickMcConnell/NarSil/";
     description = "Unofficial rewrite of Sil, a roguelike influenced by Angband";
     mainProgram = "narsil";
+    changelog = "https://github.com/NickMcConnell/NarSil/releases/tag/${version}";
     longDescription = ''
       NarSil attempts to be an almost-faithful recreation of Sil 1.3.0,
       but based on the codebase of modern Angband.
