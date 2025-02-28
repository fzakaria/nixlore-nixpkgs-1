From: "lucasew" <lucas59356@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/11] emiluaPlugins.tdlib: 1.0.3 -> 1.0.4
Date: Fri, 28 Feb 2025 22:52:46 +0000
Message-ID: <385926.patch.ecfe28c6a828@nixpkgs.nixlore.dev>
In-Reply-To: <385926@nixpkgs.nixlore.dev>
References: <385926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385926/commits/ecfe28c6a828cd41eb2461841f10ef1334e94898
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: lucasew <lucas59356@gmail.com>
---
 pkgs/development/emilua-plugins/tdlib/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/emilua-plugins/tdlib/default.nix b/pkgs/development/emilua-plugins/tdlib/default.nix
index 96c33efee197..611c1cd33b16 100644
--- a/pkgs/development/emilua-plugins/tdlib/default.nix
+++ b/pkgs/development/emilua-plugins/tdlib/default.nix
@@ -35,13 +35,13 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "emilua-tdlib";
-  version = "1.0.3";
+  version = "1.0.4";
 
   src = fetchFromGitLab {
     owner = "emilua";
     repo = "tdlib";
     rev = "v${version}";
-    hash = "sha256-14jg71m1za+WW0PP9cg1XniCupl9/RXqeEP1SE+62Ng=";
+    hash = "sha256-dqbSECQLM664l2QrkEAfT65/NBI0ghj286dt7eaxcks=";
     fetchSubmodules = true;
   };
 
