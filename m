From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] openttd: remove dependency on nlohmann_json
Date: Sun, 01 Jun 2025 23:26:26 +0000
Message-ID: <413072.patch.045f0b2c797d@nixpkgs.nixlore.dev>
In-Reply-To: <413072@nixpkgs.nixlore.dev>
References: <413072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413072/commits/045f0b2c797dd012abf760a8eeac6bf6f5195251
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was vendored from https://github.com/OpenTTD/OpenTTD/commit/ba67f39db6efa2c251999a94668cd0e10eb8f6ad onwards.
---
 pkgs/games/openttd/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/games/openttd/default.nix b/pkgs/games/openttd/default.nix
index e3be568c74b9..1fcf610f2336 100644
--- a/pkgs/games/openttd/default.nix
+++ b/pkgs/games/openttd/default.nix
@@ -11,7 +11,6 @@
   xz,
   freetype,
   fontconfig,
-  nlohmann_json,
   curl,
   icu,
   harfbuzz,
@@ -86,7 +85,6 @@ stdenv.mkDerivation (finalAttrs: {
       zlib
       freetype
       fontconfig
-      nlohmann_json
       curl
       icu
       harfbuzz
