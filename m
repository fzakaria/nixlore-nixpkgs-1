From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 28/40] malt: format with nixpkgs-fmt
Date: Sat, 02 Dec 2023 01:52:20 +0000
Message-ID: <271568.patch.f59c92509752@nixpkgs.nixlore.dev>
In-Reply-To: <271568@nixpkgs.nixlore.dev>
References: <271568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271568/commits/f59c925097529e2db49914954ee2bb77dd7d395b
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/profiling/malt/default.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/profiling/malt/default.nix b/pkgs/development/tools/profiling/malt/default.nix
index e13f488bdf74..96becd49d5e5 100644
--- a/pkgs/development/tools/profiling/malt/default.nix
+++ b/pkgs/development/tools/profiling/malt/default.nix
@@ -1,6 +1,10 @@
-{ stdenv, lib
+{ stdenv
+, lib
 , fetchFromGitHub
-, cmake, nodejs, libelf, libunwind
+, cmake
+, nodejs
+, libelf
+, libunwind
 }:
 
 stdenv.mkDerivation rec {
