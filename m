From: "RAVENz46" <ono-so-200046@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] {mullvad,tor}-browser: Add mimeTypes
Date: Tue, 02 Jul 2024 13:31:09 +0000
Message-ID: <324040.patch.f9c6ebd8f59e@nixpkgs.nixlore.dev>
In-Reply-To: <324040@nixpkgs.nixlore.dev>
References: <324040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324040/commits/f9c6ebd8f59e1da7adef8a2cb089cf042a989139
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

mullvad-browser: tor-browser: Add mimeTypes
(cherry picked from commit d712b00d96e3ce637a59383c787c1bf18df53598)
---
 .../networking/browsers/mullvad-browser/default.nix       | 8 ++++++++
 .../networking/browsers/tor-browser/default.nix           | 8 ++++++++
 2 files changed, 16 insertions(+)

diff --git a/pkgs/applications/networking/browsers/mullvad-browser/default.nix b/pkgs/applications/networking/browsers/mullvad-browser/default.nix
index b9a0b49bab2b..edb62c692abe 100644
--- a/pkgs/applications/networking/browsers/mullvad-browser/default.nix
+++ b/pkgs/applications/networking/browsers/mullvad-browser/default.nix
@@ -144,6 +144,14 @@ stdenv.mkDerivation rec {
     genericName = "Web Browser";
     comment = meta.description;
     categories = [ "Network" "WebBrowser" "Security" ];
+    mimeTypes = [
+      "text/html"
+      "text/xml"
+      "application/xhtml+xml"
+      "application/vnd.mozilla.xul+xml"
+      "x-scheme-handler/http"
+      "x-scheme-handler/https"
+    ];
   })];
 
   buildPhase = ''
diff --git a/pkgs/applications/networking/browsers/tor-browser/default.nix b/pkgs/applications/networking/browsers/tor-browser/default.nix
index f19da4505789..12b0c63b6afe 100644
--- a/pkgs/applications/networking/browsers/tor-browser/default.nix
+++ b/pkgs/applications/networking/browsers/tor-browser/default.nix
@@ -163,6 +163,14 @@ stdenv.mkDerivation rec {
     genericName = "Web Browser";
     comment = meta.description;
     categories = [ "Network" "WebBrowser" "Security" ];
+    mimeTypes = [
+      "text/html"
+      "text/xml"
+      "application/xhtml+xml"
+      "application/vnd.mozilla.xul+xml"
+      "x-scheme-handler/http"
+      "x-scheme-handler/https"
+    ];
   })];
 
   buildPhase = ''
