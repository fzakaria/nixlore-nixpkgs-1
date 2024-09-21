From: "Yugen" <134605846+i01011001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] Update default.nix
Date: Sat, 21 Sep 2024 08:10:03 +0000
Message-ID: <343451.patch.054546e5b1bc@nixpkgs.nixlore.dev>
In-Reply-To: <343451@nixpkgs.nixlore.dev>
References: <343451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343451/commits/054546e5b1bc978eb185cc4960826f7e77624462
X-GitHub-Login: i01011001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- fixed format
---
 pkgs/development/libraries/libunistring091/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/libunistring091/default.nix b/pkgs/development/libraries/libunistring091/default.nix
index 80db7ac2920c..eb6dc35309c2 100644
--- a/pkgs/development/libraries/libunistring091/default.nix
+++ b/pkgs/development/libraries/libunistring091/default.nix
@@ -50,7 +50,7 @@ stdenv.mkDerivation (finalAttrs: {
     longDescription = ''
       This downgraded version 0.9.1 of library 'libunistring' provides missing dependencies which is no longer provided in the latest releases.
       Such as: libunistring.so.2
-   '';
+    '';
 
     license = lib.licenses.lgpl3Plus;
 
