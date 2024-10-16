From: "Markus Kowalewski" <markus.kowalewski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 082/100] aocl-utils: apply nixfmt
Date: Wed, 16 Oct 2024 06:24:40 +0000
Message-ID: <348969.patch.09bd91e8278e@nixpkgs.nixlore.dev>
In-Reply-To: <348969@nixpkgs.nixlore.dev>
References: <348969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348969/commits/09bd91e8278e3f85e5af586108e269062bc2156b
X-GitHub-Login: growler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ao/aocl-utils/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ao/aocl-utils/package.nix b/pkgs/by-name/ao/aocl-utils/package.nix
index 6bb0dc69601a..1dc44ad7c08c 100644
--- a/pkgs/by-name/ao/aocl-utils/package.nix
+++ b/pkgs/by-name/ao/aocl-utils/package.nix
@@ -1,4 +1,9 @@
-{ lib, stdenv, fetchFromGitHub, cmake } :
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+}:
 
 stdenv.mkDerivation rec {
   pname = "aocl-utils";
