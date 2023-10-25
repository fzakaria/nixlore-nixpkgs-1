From: "hacker1024" <hacker1024@users.sourceforge.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/32] dart: Add headings to nix-shell documentation sections
Date: Wed, 25 Oct 2023 13:49:33 +0000
Message-ID: <263345.patch.dbc05b2c8097@nixpkgs.nixlore.dev>
In-Reply-To: <263345@nixpkgs.nixlore.dev>
References: <263345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263345/commits/dbc05b2c8097ab94af390d3e475a3caf44e4149f
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/languages-frameworks/dart.section.md | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/doc/languages-frameworks/dart.section.md b/doc/languages-frameworks/dart.section.md
index 5c279a14170e..572ea75781fc 100644
--- a/doc/languages-frameworks/dart.section.md
+++ b/doc/languages-frameworks/dart.section.md
@@ -38,7 +38,7 @@ buildDartApplication rec {
 }
 ```
 
-### Usage with nix-shell
+### Usage with nix-shell {#ssec-dart-applications-nix-shell}
 
 As `buildDartApplication` provides dependencies instead of `pub get`, Dart needs to be explicitly told where to find them.
 
@@ -75,7 +75,7 @@ flutter.buildFlutterApplication {
   depsListFile = ./deps.json;
 }
 
-### Usage with nix-shell
+### Usage with nix-shell {#ssec-dart-flutter-nix-shell}
 
-See the [Dart documentation](#ssec-dart-applications) nix-shell instructions.
+See the [Dart documentation](#ssec-dart-applications-nix-shell) nix-shell instructions.
 ```
