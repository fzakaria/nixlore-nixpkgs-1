From: "PerchunPak" <git@perchun.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] astal.source: 0-unstable-2025-03-21 -> 0-unstable-2025-05-12
Date: Fri, 23 May 2025 19:15:28 +0000
Message-ID: <410270.patch.2474a6483aad@nixpkgs.nixlore.dev>
In-Reply-To: <410270@nixpkgs.nixlore.dev>
References: <410270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410270/commits/2474a6483aada10636064fc9b202871d5abc37a1
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Aylur/astal/compare/dc0e5d37abe9424c53dcbd2506a4886ffee6296e...4820a3e37cc8eb81db6ed991528fb23472a8e4de
---
 pkgs/development/libraries/astal/source.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/astal/source.nix b/pkgs/development/libraries/astal/source.nix
index f3a324e1b5ee..09877fcf5bd0 100644
--- a/pkgs/development/libraries/astal/source.nix
+++ b/pkgs/development/libraries/astal/source.nix
@@ -7,15 +7,15 @@ let
   originalDrv = fetchFromGitHub {
     owner = "Aylur";
     repo = "astal";
-    rev = "dc0e5d37abe9424c53dcbd2506a4886ffee6296e";
-    hash = "sha256-5WgfJAeBpxiKbTR/gJvxrGYfqQRge5aUDcGKmU1YZ1Q=";
+    rev = "4820a3e37cc8eb81db6ed991528fb23472a8e4de";
+    hash = "sha256-SaHAtzUyfm4urAcUEZlBFn7dWhoDqA6kaeFZ11CCTf8=";
   };
 in
 originalDrv.overrideAttrs (
   final: prev: {
     name = "${final.pname}-${final.version}"; # fetchFromGitHub already defines name
     pname = "astal-source";
-    version = "0-unstable-2025-03-21";
+    version = "0-unstable-2025-05-12";
 
     meta = prev.meta // {
       description = "Building blocks for creating custom desktop shells (source)";
