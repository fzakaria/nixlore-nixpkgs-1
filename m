From: "Ingo Reitz" <9l@9lo.re>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ytmdesktop: StartupWMClass, desktopName Capitalisation
Date: Sat, 10 Aug 2024 17:58:37 +0000
Message-ID: <333742.patch.237e7781f532@nixpkgs.nixlore.dev>
In-Reply-To: <333742@nixpkgs.nixlore.dev>
References: <333742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333742/commits/237e7781f532c62c149693fbd7e002cb7a339190
X-GitHub-Login: ninelore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/yt/ytmdesktop/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/yt/ytmdesktop/package.nix b/pkgs/by-name/yt/ytmdesktop/package.nix
index 599f62347cd5..21d32541bcc3 100644
--- a/pkgs/by-name/yt/ytmdesktop/package.nix
+++ b/pkgs/by-name/yt/ytmdesktop/package.nix
@@ -16,7 +16,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   desktopItems = [
     (makeDesktopItem {
-      desktopName = "Youtube Music Desktop App";
+      desktopName = "YouTube Music Desktop App";
       exec = "ytmdesktop";
       icon = "ytmdesktop";
       name = "ytmdesktop";
@@ -27,6 +27,7 @@ stdenv.mkDerivation (finalAttrs: {
         "Audio"
       ];
       startupNotify = true;
+      startupWMClass = "YouTube Music Desktop App";
     })
   ];
 
