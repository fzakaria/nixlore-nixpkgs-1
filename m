From: "Jost Alemann" <jost_alemann@me.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] readest: 0.9.36 -> 0.9.37
Date: Thu, 24 Apr 2025 20:17:57 +0000
Message-ID: <401550.patch.80483db032e8@nixpkgs.nixlore.dev>
In-Reply-To: <401550@nixpkgs.nixlore.dev>
References: <401550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401550/commits/80483db032e8342c7d6bcdf25133dc8b9e2729d8
X-GitHub-Login: ddogfoodd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/readest/readest/releases/tag/v0.9.37
Diff: https://github.com/readest/readest/compare/v0.9.36...v0.9.37
---
 pkgs/by-name/re/readest/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/re/readest/package.nix b/pkgs/by-name/re/readest/package.nix
index 0ef4a4eca7a0..5af088917d0a 100644
--- a/pkgs/by-name/re/readest/package.nix
+++ b/pkgs/by-name/re/readest/package.nix
@@ -19,13 +19,13 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "readest";
-  version = "0.9.36";
+  version = "0.9.37";
 
   src = fetchFromGitHub {
     owner = "readest";
     repo = "readest";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-r/mpqeHKo6oQqNCnFByxHZf7RSWD5esZbweAEuda9ME=";
+    hash = "sha256-p5qZwNb2HtdMgCH/GWLnprL5LHpre8z+ffmjfCFaHh8=";
     fetchSubmodules = true;
   };
 
