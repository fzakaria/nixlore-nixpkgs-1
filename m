From: "tarneo" <tarneo@tarneo.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qutebrowser: 3.3.1 -> 3.4.0
Date: Mon, 16 Dec 2024 13:18:00 +0000
Message-ID: <365595.patch.5eb803c7b22e@nixpkgs.nixlore.dev>
In-Reply-To: <365595@nixpkgs.nixlore.dev>
References: <365595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365595/commits/5eb803c7b22ee6f4ef62cfd9605f2b2c2555502c
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://qutebrowser.com/doc/changelog.html
(cherry picked from commit dc34232b0042a01a109dca55e0d71d5c02827177)
---
 pkgs/applications/networking/browsers/qutebrowser/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/browsers/qutebrowser/default.nix b/pkgs/applications/networking/browsers/qutebrowser/default.nix
index f0f0800b2ae4..1de7936f7d7f 100644
--- a/pkgs/applications/networking/browsers/qutebrowser/default.nix
+++ b/pkgs/applications/networking/browsers/qutebrowser/default.nix
@@ -36,7 +36,7 @@ let
       stripRoot = false;
     };
 
-  version = "3.3.1";
+  version = "3.4.0";
 in
 
 python3.pkgs.buildPythonApplication {
@@ -46,7 +46,7 @@ python3.pkgs.buildPythonApplication {
 
   src = fetchurl {
     url = "https://github.com/qutebrowser/qutebrowser/releases/download/v${version}/qutebrowser-${version}.tar.gz";
-    hash = "sha256-qttkrMxzC8mhXONByaBYCx82OD7Uh09U0xzh2r6U4Xo=";
+    hash = "sha256-gUEkwO0zdDDmE6HaNm1eOJBMsgSa+xUFlxRWylymIj4=";
   };
 
   # Needs tox
