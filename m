From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] projectlibre: make deterministic
Date: Mon, 11 Mar 2024 12:25:46 +0000
Message-ID: <294958.patch.287d631ab316@nixpkgs.nixlore.dev>
In-Reply-To: <294958@nixpkgs.nixlore.dev>
References: <294958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294958/commits/287d631ab316c0c3d4152fd5cc6e15dee06987ac
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/projectlibre/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/misc/projectlibre/default.nix b/pkgs/applications/misc/projectlibre/default.nix
index 63d863968557..b0591cc0c12a 100644
--- a/pkgs/applications/misc/projectlibre/default.nix
+++ b/pkgs/applications/misc/projectlibre/default.nix
@@ -3,6 +3,7 @@
 , fetchgit
 , ant
 , jdk
+, stripJavaArchivesHook
 , makeWrapper
 , jre
 , coreutils
@@ -22,6 +23,7 @@ stdenv.mkDerivation {
   nativeBuildInputs = [
     ant
     jdk
+    stripJavaArchivesHook
     makeWrapper
   ];
 
