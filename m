From: "Darwin Cereska" <157426553+darwincereska@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] noi: formatted
Date: Thu, 26 Dec 2024 04:50:29 +0000
Message-ID: <368250.patch.8c25bb31c34b@nixpkgs.nixlore.dev>
In-Reply-To: <368250@nixpkgs.nixlore.dev>
References: <368250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368250/commits/8c25bb31c34b2a2c0f8bf3af63c40aeb86dbeb26
X-GitHub-Login: darwincereska
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/no/noi/package.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/no/noi/package.nix b/pkgs/by-name/no/noi/package.nix
index 67502e828ce9..2261d39f96b3 100644
--- a/pkgs/by-name/no/noi/package.nix
+++ b/pkgs/by-name/no/noi/package.nix
@@ -1,7 +1,7 @@
 {
- lib,
- appimageTools,
- fetchurl
+  lib,
+  appimageTools,
+  fetchurl,
 }:
 let
   pname = "noi";
@@ -13,7 +13,8 @@ let
   appimageContents = appimageTools.extract {
     inherit pname version src;
   };
-in appimageTools.wrapType2 {
+in
+appimageTools.wrapType2 {
   inherit pname version src;
   extraInstallCommands = ''
     mkdir -p $out/share/applications
