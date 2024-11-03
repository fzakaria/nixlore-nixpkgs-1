From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] msgpack-cxx: 6.1.1 -> 7.0.0
Date: Sun, 03 Nov 2024 14:28:29 +0000
Message-ID: <353400.patch.6b2ddb02efbf@nixpkgs.nixlore.dev>
In-Reply-To: <353400@nixpkgs.nixlore.dev>
References: <353400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353400/commits/6b2ddb02efbf765eea27e8e84f328f66743a793f
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/msgpack/msgpack-c/compare/refs/tags/cpp-6.1.1...cpp-7.0.0

Changelog: https://github.com/msgpack/msgpack-c/blob/refs/tags/cpp-7.0.0/CHANGELOG.md
---
 pkgs/by-name/ms/msgpack-cxx/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ms/msgpack-cxx/package.nix b/pkgs/by-name/ms/msgpack-cxx/package.nix
index 73664813612d..850b6a26a4aa 100644
--- a/pkgs/by-name/ms/msgpack-cxx/package.nix
+++ b/pkgs/by-name/ms/msgpack-cxx/package.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "msgpack-cxx";
-  version = "6.1.1";
+  version = "7.0.0";
 
   src = fetchFromGitHub {
     owner = "msgpack";
     repo = "msgpack-c";
     rev = "refs/tags/cpp-${finalAttrs.version}";
-    hash = "sha256-m0Ki+9/nZo2b4BUT+gUtdxok5I7xQtcfnMkbG+OHsKs=";
+    hash = "sha256-kg4mpNiigfZ59ZeL8LXEHwtkLU8Po+vgRcUcgTJd+h4=";
   };
 
   strictDeps = true;
