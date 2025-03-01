From: "linsui" <36977733+linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] goldendict-ng: 24.09.1 -> 25.02.0
Date: Sat, 01 Mar 2025 08:05:11 +0000
Message-ID: <386005.patch.61e0966b1587@nixpkgs.nixlore.dev>
In-Reply-To: <386005@nixpkgs.nixlore.dev>
References: <386005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386005/commits/61e0966b1587444f68f587d096efdb5c791f428a
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/goldendict-ng/default.nix | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/misc/goldendict-ng/default.nix b/pkgs/applications/misc/goldendict-ng/default.nix
index a0afd9824511..bd8c911eac89 100644
--- a/pkgs/applications/misc/goldendict-ng/default.nix
+++ b/pkgs/applications/misc/goldendict-ng/default.nix
@@ -24,20 +24,19 @@
   qtwayland,
   qt5compat,
   qtmultimedia,
-  qtspeech,
   wrapQtAppsHook,
   wrapGAppsHook3,
 }:
 
-stdenv.mkDerivation (finalAttrs: {
+stdenv.mkDerivation {
   pname = "goldendict-ng";
-  version = "24.09.1";
+  version = "25.02.0";
 
   src = fetchFromGitHub {
     owner = "xiaoyifang";
     repo = "goldendict-ng";
-    rev = "v${finalAttrs.version}-Release.ca9dd133";
-    hash = "sha256-HvXC9fNLDZAEtXNjzFmaKz9Ih3n4Au69NPMuVeCiQPk=";
+    tag = "v25.02.0-Release.e895b18c";
+    hash = "sha256-k8pGzrSFbAUP7DG3lSAYBa5WeeSUbjZMvMqmxPqdT3E=";
   };
 
   nativeBuildInputs = [
@@ -96,4 +95,4 @@ stdenv.mkDerivation (finalAttrs: {
     ];
     license = licenses.gpl3Plus;
   };
-})
+}
