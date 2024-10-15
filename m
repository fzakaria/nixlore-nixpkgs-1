From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] openpgp-card-tools: 0.11.4 -> 0.11.6
Date: Tue, 15 Oct 2024 17:38:05 +0000
Message-ID: <348843.patch.b16ded58a0de@nixpkgs.nixlore.dev>
In-Reply-To: <348843@nixpkgs.nixlore.dev>
References: <348843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348843/commits/b16ded58a0def1289c3f948edc5347a5b441eb76
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://codeberg.org/openpgp-card/openpgp-card-tools/compare/v0.11.4...v0.11.6
---
 pkgs/by-name/op/openpgp-card-tools/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/op/openpgp-card-tools/package.nix b/pkgs/by-name/op/openpgp-card-tools/package.nix
index db1e140f583f..5ed445a55eef 100644
--- a/pkgs/by-name/op/openpgp-card-tools/package.nix
+++ b/pkgs/by-name/op/openpgp-card-tools/package.nix
@@ -12,17 +12,17 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "openpgp-card-tools";
-  version = "0.11.4";
+  version = "0.11.6";
 
   src = fetchFromGitea {
     domain = "codeberg.org";
     owner = "openpgp-card";
     repo = "openpgp-card-tools";
     rev = "v${version}";
-    hash = "sha256-XW9UYI588ZQGtBvsElFc2FF2GdYD2kZ2qbr51i3JE3w=";
+    hash = "sha256-ZnIJLNg9soRzGEjoRNbUzDUtj71y54t+qTC4QDjiCmM=";
   };
 
-  cargoHash = "sha256-qpUWy/YTel+xwq2SdilyAyURKxqAYw7hYdQ+fPYtfHk=";
+  cargoHash = "sha256-t+fKCviu9UOz2GHkIBqtSp0vyqXPAR1TuWi4yOYR0Bc=";
 
   nativeBuildInputs = [ pkg-config rustPlatform.bindgenHook ];
 
