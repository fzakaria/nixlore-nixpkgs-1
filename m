From: "goyalyashpal" <yashpalgoyal1304@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 30/30] build: Use electron_36
Date: Mon, 30 Jun 2025 15:14:51 +0000
Message-ID: <421273.patch.2fa0e4e0b24a@nixpkgs.nixlore.dev>
In-Reply-To: <421273@nixpkgs.nixlore.dev>
References: <421273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421273/commits/2fa0e4e0b24a530bb2102ccec53d6246754d8df2
X-GitHub-Login: goyalyashpal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

*
https://github.com/eclipse-theia/theia/commit/e9b853ea9ccf58dfa74f8204240f3238aa832f6a
---
 pkgs/by-name/th/theia-ide/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/th/theia-ide/package.nix b/pkgs/by-name/th/theia-ide/package.nix
index d892bfde9601..2259b8195a3a 100644
--- a/pkgs/by-name/th/theia-ide/package.nix
+++ b/pkgs/by-name/th/theia-ide/package.nix
@@ -13,7 +13,7 @@
   ## Needed for Executing package.json scripts
   nodejs_22,
   python3,
-  electron,
+  electron_36,
 
   ## Needed for Compiling the native modules
   pkg-config,
@@ -57,6 +57,7 @@
 
 let
   nodejs = nodejs_22;
+  electron = electron_36;
   artifactName = "theia-ide";
 in
 
