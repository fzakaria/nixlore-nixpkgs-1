From: "Jordan Gregory" <jordan@j4ng5y.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] update go1.21 to 1.21.3
Date: Tue, 17 Oct 2023 22:13:34 +0000
Message-ID: <261730.patch.e424f3e4f64a@nixpkgs.nixlore.dev>
In-Reply-To: <261730@nixpkgs.nixlore.dev>
References: <261730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261730/commits/e424f3e4f64a65d6f597da89a6c5a2e67df3f213
X-GitHub-Login: j4ng5y
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Jordan Gregory <jordan@j4ng5y.dev>

add sha

Signed-off-by: Jordan Gregory <jordan@j4ng5y.dev>

junk hash

Signed-off-by: Jordan Gregory <jordan@j4ng5y.dev>

real hash

Signed-off-by: Jordan Gregory <jordan@j4ng5y.dev>

lol

Signed-off-by: Jordan Gregory <jordan@j4ng5y.dev>
---
 pkgs/development/compilers/go/1.21.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/go/1.21.nix b/pkgs/development/compilers/go/1.21.nix
index e0562ad32b98..7806cf074438 100644
--- a/pkgs/development/compilers/go/1.21.nix
+++ b/pkgs/development/compilers/go/1.21.nix
@@ -46,11 +46,11 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "go";
-  version = "1.21.1";
+  version = "1.21.3";
 
   src = fetchurl {
     url = "https://go.dev/dl/go${finalAttrs.version}.src.tar.gz";
-    hash = "sha256-v6Nr916aHpy725q8+dFwfkeb06B4gKiuNWTK7lcRy5k=";
+    hash = "sha256-GG8rb4yLcE5paCGwmrIEGlwe4T3LwxVqE63PdZMe5Ig=";
   };
 
   strictDeps = true;
