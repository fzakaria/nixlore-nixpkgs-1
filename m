From: "Eduardo Espadeiro" <eduardo.espadeiro@tecnico.ulisboa.pt>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] _0xproto: 1.300 -> 1.500
Date: Thu, 18 Jan 2024 18:39:56 +0000
Message-ID: <281840.patch.a7a631194953@nixpkgs.nixlore.dev>
In-Reply-To: <281840@nixpkgs.nixlore.dev>
References: <281840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281840/commits/a7a6311949534f0e72cdef0f78440eadf6b850c9
X-GitHub-Login: EdSwordsmith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/fonts/0xproto/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/data/fonts/0xproto/default.nix b/pkgs/data/fonts/0xproto/default.nix
index 25a1fa585bc2..46fc708bc33f 100644
--- a/pkgs/data/fonts/0xproto/default.nix
+++ b/pkgs/data/fonts/0xproto/default.nix
@@ -4,14 +4,14 @@
 }:
 stdenvNoCC.mkDerivation rec {
   pname = "0xproto";
-  version = "1.300";
+  version = "1.500";
 
   src = let
     underscoreVersion = builtins.replaceStrings ["."] ["_"] version;
   in
     fetchzip {
       url = "https://github.com/0xType/0xProto/releases/download/${version}/0xProto_${underscoreVersion}.zip";
-      hash = "sha256-RanIMf9P2lFOF3kJS6jMlh/X6jttofbHSqFUJxWSqKk=";
+      hash = "sha256-4yZtYjNLHDsF16brUADzwS4/Ha0g+g0mU+sl8Gb9Zm0=";
     };
 
   installPhase = ''
