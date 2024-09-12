From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] gforth: adjust comment
Date: Thu, 12 Sep 2024 13:40:26 +0000
Message-ID: <341384.patch.db5f130b432c@nixpkgs.nixlore.dev>
In-Reply-To: <341384@nixpkgs.nixlore.dev>
References: <341384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341384/commits/db5f130b432c501ea758f79ff1dd23cfc4a24cb0
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This no longer uses the `swig3` package.
---
 pkgs/development/compilers/gforth/swig.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/gforth/swig.nix b/pkgs/development/compilers/gforth/swig.nix
index 92d4c2dcc97f..84cdaee6a36a 100644
--- a/pkgs/development/compilers/gforth/swig.nix
+++ b/pkgs/development/compilers/gforth/swig.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
 }:
 
-## for updating to swig4, see
+## for updating to SWIG 4, see
 ## https://github.com/GeraldWodni/swig/pull/6
 (swig.overrideAttrs (old: {
   version = "3.0.9-forth";
