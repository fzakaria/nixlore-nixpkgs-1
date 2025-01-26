From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] vigra: enableParallelBuilding = true
Date: Sun, 26 Jan 2025 23:16:12 +0000
Message-ID: <377159.patch.07905bdade86@nixpkgs.nixlore.dev>
In-Reply-To: <377159@nixpkgs.nixlore.dev>
References: <377159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377159/commits/07905bdade86c81fa1f3f5e45c41edaa78131329
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 48f7505b0705d8cfa18cc7faee1d8440b18f9103)
---
 pkgs/development/libraries/vigra/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/libraries/vigra/default.nix b/pkgs/development/libraries/vigra/default.nix
index b988daafaa39..f68029b42855 100644
--- a/pkgs/development/libraries/vigra/default.nix
+++ b/pkgs/development/libraries/vigra/default.nix
@@ -51,6 +51,8 @@ stdenv.mkDerivation rec {
       "-DCMAKE_C_FLAGS=-fPIC"
     ];
 
+  enableParallelBuilding = true;
+
   meta = with lib; {
     description = "Novel computer vision C++ library with customizable algorithms and data structures";
     mainProgram = "vigra-config";
