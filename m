From: =?utf-8?q?Jalil_David_Salam=C3=A9_Messina?= <jalil.salame@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] mdbook: 0.4.37 -> 0.4.40
Date: Wed, 03 Jul 2024 22:58:06 +0000
Message-ID: <324432.patch.9be682083cd3@nixpkgs.nixlore.dev>
In-Reply-To: <324432@nixpkgs.nixlore.dev>
References: <324432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324432/commits/9be682083cd3c292e74628acae37eafad706b8bb
X-GitHub-Login: jalil-salame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Changelog][1]

[1]: https://github.com/rust-lang/mdBook/blob/master/CHANGELOG.md#mdbook-0440
---
 pkgs/tools/text/mdbook/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/text/mdbook/default.nix b/pkgs/tools/text/mdbook/default.nix
index e6a4409345fe..7fd39f40ef0a 100644
--- a/pkgs/tools/text/mdbook/default.nix
+++ b/pkgs/tools/text/mdbook/default.nix
@@ -1,5 +1,5 @@
 { lib, stdenv, fetchFromGitHub, nix, rustPlatform, CoreServices, installShellFiles }: let
-  version = "0.4.37";
+  version = "0.4.40";
 in rustPlatform.buildRustPackage {
   inherit version;
   pname = "mdbook";
@@ -8,10 +8,10 @@ in rustPlatform.buildRustPackage {
     owner = "rust-lang";
     repo = "mdBook";
     rev = "refs/tags/v${version}";
-    sha256 = "sha256-A8ZSqIG+rGKwggs9ogvbMIi9gClFKe8gS6D5W426ebc=";
+    sha256 = "sha256-GGQK2Mf3EK1rwBMzQkAzWAaK6Fh0Qqqf8dtDjZPxOMA=";
   };
 
-  cargoHash = "sha256-8GQM4pHiFbyoRkOx3SXuIV118ndzL+O+eA+Gd2jbsdI=";
+  cargoHash = "sha256-jriSQHn+Y+EWtwDJeMTAuCCHR7fEtWsErAxbG9a4pts=";
 
   nativeBuildInputs = [ installShellFiles ];
 
