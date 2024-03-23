From: "ifurther" <55025025+ifurther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] teamviewer: add qtquickcontrols2
Date: Sat, 23 Mar 2024 17:22:10 +0000
Message-ID: <298405.patch.62cc365593a3@nixpkgs.nixlore.dev>
In-Reply-To: <298405@nixpkgs.nixlore.dev>
References: <298405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298405/commits/62cc365593a326710ef350e3928b5d8d20cd650f
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 853a175a340dc8db28af0ee1ec312e880515117a)
---
 pkgs/applications/networking/remote/teamviewer/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/remote/teamviewer/default.nix b/pkgs/applications/networking/remote/teamviewer/default.nix
index 25ba90c40a83..82a98c0579c7 100644
--- a/pkgs/applications/networking/remote/teamviewer/default.nix
+++ b/pkgs/applications/networking/remote/teamviewer/default.nix
@@ -9,6 +9,7 @@
 , qtbase
 , qtwebengine
 , qtx11extras
+, qtquickcontrols2
 , getconf
 , glibc
 , libXrandr
@@ -50,7 +51,7 @@ mkDerivation rec {
   '';
 
   nativeBuildInputs = [ autoPatchelfHook makeWrapper wrapQtAppsHook ];
-  buildInputs = [ qtbase qtwebengine qtx11extras icu63 ];
+  buildInputs = [ qtbase qtwebengine qtx11extras qtquickcontrols2 icu63 ];
 
   installPhase = ''
     mkdir -p $out/share/teamviewer $out/bin $out/share/applications
