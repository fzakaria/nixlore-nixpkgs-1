From: "Martin Madsen" <mj@blackbird.online>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] napi-rs-cli: 2.12.0 -> 2.16.5
Date: Wed, 06 Dec 2023 18:05:11 +0000
Message-ID: <272524.patch.75cbf2f03133@nixpkgs.nixlore.dev>
In-Reply-To: <272524@nixpkgs.nixlore.dev>
References: <272524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272524/commits/75cbf2f031338c8930bee795f5ef7a8bfabeab95
X-GitHub-Login: martinjlowm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Versions above 2.12 adds a number of new features and bugfixes, particularly
https://github.com/napi-rs/napi-rs/commit/3d48d4464bd3b5c7866183bad007fcc9269d8721
that ensures re-exported types are written to the type definition file.

Changelog: https://github.com/napi-rs/napi-rs/compare/@napi-rs/cli@2.12.0...@napi-rs/cli@2.16.5
---
 pkgs/development/tools/napi-rs-cli/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/napi-rs-cli/default.nix b/pkgs/development/tools/napi-rs-cli/default.nix
index e32658713866..c00ee2de2bfb 100644
--- a/pkgs/development/tools/napi-rs-cli/default.nix
+++ b/pkgs/development/tools/napi-rs-cli/default.nix
@@ -2,11 +2,11 @@
 
 stdenv.mkDerivation rec {
   pname = "napi-rs-cli";
-  version = "2.12.0";
+  version = "2.16.5";
 
   src = fetchurl {
     url = "https://registry.npmjs.org/@napi-rs/cli/-/cli-${version}.tgz";
-    hash = "sha256-TGhPPv73tb3tr1cY9mUuN4FaVql5tGh436uJeTkbnJs=";
+    hash = "sha256-axNzUp25LD0mSMtMwp1U9VpNfgZlyvpOkFJm05of0nU=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
