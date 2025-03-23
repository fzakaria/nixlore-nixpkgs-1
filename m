From: "Jost Alemann" <jost_alemann@me.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] readest: 0.9.23 -> 0.9.25
Date: Sun, 23 Mar 2025 20:17:05 +0000
Message-ID: <392500.patch.24b2d78030d2@nixpkgs.nixlore.dev>
In-Reply-To: <392500@nixpkgs.nixlore.dev>
References: <392500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392500/commits/24b2d78030d2b6d3dcd3be74083556a65bb70e22
X-GitHub-Login: ddogfoodd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/readest/readest/releases/tag/v0.9.25
Diff: https://github.com/readest/readest/compare/v0.9.23...v0.9.25
---
 pkgs/by-name/re/readest/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/re/readest/package.nix b/pkgs/by-name/re/readest/package.nix
index 2e39521699a3..85be4df34677 100644
--- a/pkgs/by-name/re/readest/package.nix
+++ b/pkgs/by-name/re/readest/package.nix
@@ -19,13 +19,13 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "readest";
-  version = "0.9.23";
+  version = "0.9.25";
 
   src = fetchFromGitHub {
     owner = "readest";
     repo = "readest";
     tag = "v${version}";
-    hash = "sha256-MveWZ+9SSd6mPw580U8d8aP7c4rl4861VzCKHpOKiXU=";
+    hash = "sha256-AHPSkrCmtoM7K8v6+vu+jeKJ7u2srro1d7vn5oSIHX8=";
     fetchSubmodules = true;
   };
 
