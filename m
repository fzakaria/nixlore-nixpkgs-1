From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/14] lyrebird: update homepage
Date: Sat, 22 Mar 2025 13:09:09 +0000
Message-ID: <392090.patch.564a67bb518b@nixpkgs.nixlore.dev>
In-Reply-To: <392090@nixpkgs.nixlore.dev>
References: <392090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392090/commits/564a67bb518bc6d8f50a14e84a1c3f3834c51ab0
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ly/lyrebird/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ly/lyrebird/package.nix b/pkgs/by-name/ly/lyrebird/package.nix
index fa70d065c157..7774c9289e5e 100644
--- a/pkgs/by-name/ly/lyrebird/package.nix
+++ b/pkgs/by-name/ly/lyrebird/package.nix
@@ -30,7 +30,7 @@ python3Packages.buildPythonApplication rec {
   doCheck = false;
 
   src = fetchFromGitHub {
-    owner = "chxrlt";
+    owner = "lyrebird-voice-changer";
     repo = "lyrebird";
     tag = "v${version}";
     sha256 = "sha256-VIYcOxvSpzRvJMzEv2i5b7t0WMF7aQxB4Y1jfvuZN/Y=";
@@ -74,7 +74,7 @@ python3Packages.buildPythonApplication rec {
   meta = with lib; {
     description = "Simple and powerful voice changer for Linux, written in GTK 3";
     mainProgram = "lyrebird";
-    homepage = "https://github.com/chxrlt/lyrebird";
+    homepage = "https://github.com/lyrebird-voice-changer/lyrebird";
     license = licenses.mit;
     maintainers = with maintainers; [ OPNA2608 ];
     platforms = platforms.linux;
