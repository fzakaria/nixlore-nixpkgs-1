From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/27] python3Packages.pyarrow: remove dontUseSetuptoolsCheck specification
Date: Wed, 19 Feb 2025 21:58:57 +0000
Message-ID: <383487.patch.9b09547993fa@nixpkgs.nixlore.dev>
In-Reply-To: <383487@nixpkgs.nixlore.dev>
References: <383487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383487/commits/9b09547993facf7cbb7e965c7c3158064ff7a65b
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

setuptooolsCheckHooks has been removed.
---
 pkgs/development/python-modules/pyarrow/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyarrow/default.nix b/pkgs/development/python-modules/pyarrow/default.nix
index 46a1151edd04..9b0cf844422a 100644
--- a/pkgs/development/python-modules/pyarrow/default.nix
+++ b/pkgs/development/python-modules/pyarrow/default.nix
@@ -142,8 +142,6 @@ buildPythonPackage rec {
 
   disabledTests = [ "GcsFileSystem" ];
 
-  dontUseSetuptoolsCheck = true;
-
   preCheck =
     ''
       shopt -s extglob
