From: "Qiming Chu" <cchuqiming@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] circt: 1.112.0 -> 1.113.0
Date: Sat, 12 Apr 2025 04:23:10 +0000
Message-ID: <398061.patch.eef462a1ec79@nixpkgs.nixlore.dev>
In-Reply-To: <398061@nixpkgs.nixlore.dev>
References: <398061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398061/commits/eef462a1ec79da19f408ee3c56f2765d676d4687
X-GitHub-Login: Emin017
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Qiming Chu <cchuqiming@gmail.com>
---
 pkgs/by-name/ci/circt/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ci/circt/package.nix b/pkgs/by-name/ci/circt/package.nix
index 5f2e46b344db..3ab99086930d 100644
--- a/pkgs/by-name/ci/circt/package.nix
+++ b/pkgs/by-name/ci/circt/package.nix
@@ -19,12 +19,12 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "circt";
-  version = "1.112.0";
+  version = "1.113.0";
   src = fetchFromGitHub {
     owner = "llvm";
     repo = "circt";
     rev = "firtool-${version}";
-    hash = "sha256-yh7/2QsUO2/sCyrgT8QTBC/BENEZNmXoHTIiz5abngw=";
+    hash = "sha256-hzS9ztX2/n4PJIerwQ5DNIuV6975KgyitOvG2jHNM/w=";
     fetchSubmodules = true;
   };
 
