From: "Mario Rodas" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ocamlPackages.luv: 0.5.12 -> 0.5.13
Date: Tue, 13 Feb 2024 11:23:57 +0000
Message-ID: <288512.patch.e63302016ffe@nixpkgs.nixlore.dev>
In-Reply-To: <288512@nixpkgs.nixlore.dev>
References: <288512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288512/commits/e63302016ffe2d77db473482facdf6ca15315eef
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/aantron/luv/compare/0.5.12...0.5.13

Changelog: https://github.com/aantron/luv/releases/tag/0.5.13
---
 pkgs/development/ocaml-modules/luv/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/luv/default.nix b/pkgs/development/ocaml-modules/luv/default.nix
index 3f2d462fd15e..5fcc152f72b0 100644
--- a/pkgs/development/ocaml-modules/luv/default.nix
+++ b/pkgs/development/ocaml-modules/luv/default.nix
@@ -6,13 +6,13 @@
 
 buildDunePackage rec {
   pname = "luv";
-  version = "0.5.12";
+  version = "0.5.13";
 
   minimalOCamlVersion = "4.03";
 
   src = fetchurl {
     url = "https://github.com/aantron/luv/releases/download/${version}/luv-${version}.tar.gz";
-    sha256 = "sha256-dp9qCIYqSdROIAQ+Jw73F3vMe7hnkDe8BgZWImNMVsA=";
+    hash = "sha256-WaYWvOZYG9ftQn3WpkD/NZ8qVO7bXetf7rNUMXVsIlI=";
   };
 
   postConfigure = ''
@@ -30,6 +30,7 @@ buildDunePackage rec {
   meta = with lib; {
     homepage = "https://github.com/aantron/luv";
     description = "Binding to libuv: cross-platform asynchronous I/O";
+    changelog = "https://github.com/aantron/luv/releases/tag/${version}";
     # MIT-licensed, extra licenses apply partially to libuv vendor
     license = with licenses; [ mit bsd2 bsd3 cc-by-sa-40 ];
     maintainers = with maintainers; [ locallycompact sternenseemann ];
