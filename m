From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/27] hifiscan: remove dontUseSetuptoolsCheck specification
Date: Wed, 19 Feb 2025 21:58:46 +0000
Message-ID: <383487.patch.7d594dc01b2f@nixpkgs.nixlore.dev>
In-Reply-To: <383487@nixpkgs.nixlore.dev>
References: <383487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383487/commits/7d594dc01b2f9524f6fafaeeb0da0383214c2845
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

setuptooolsCheckHooks has been removed.
---
 pkgs/by-name/hi/hifiscan/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/hi/hifiscan/package.nix b/pkgs/by-name/hi/hifiscan/package.nix
index deedff446c16..3f8ad858d683 100644
--- a/pkgs/by-name/hi/hifiscan/package.nix
+++ b/pkgs/by-name/hi/hifiscan/package.nix
@@ -20,8 +20,6 @@ python3Packages.buildPythonApplication {
     pyqtgraph
   ];
 
-  dontUseSetuptoolsCheck = true;
-
   src = fetchPypi {
     inherit pname version hash;
   };
