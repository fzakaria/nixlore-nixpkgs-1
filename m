From: "Roland Conybeare" <rconybeare@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] sphinxcontrib-ditaa: fix trailing whitespace
Date: Sun, 05 May 2024 16:35:47 +0000
Message-ID: <309307.patch.2df67b65a050@nixpkgs.nixlore.dev>
In-Reply-To: <309307@nixpkgs.nixlore.dev>
References: <309307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309307/commits/2df67b65a0502ede639d177e77f0ba715db2a69c
X-GitHub-Login: Rconybea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/sphinxcontrib-ditaa/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/sphinxcontrib-ditaa/default.nix b/pkgs/development/python-modules/sphinxcontrib-ditaa/default.nix
index f7cb5746d9e3..56b0830739d0 100644
--- a/pkgs/development/python-modules/sphinxcontrib-ditaa/default.nix
+++ b/pkgs/development/python-modules/sphinxcontrib-ditaa/default.nix
@@ -21,7 +21,7 @@ buildPythonPackage rec {
   buildInputs = [ mock sphinx-testing ];
   propagatedBuildInputs = [ sphinx ditaa ];
 
-  # no tests provided 
+  # no tests provided
   doCheck = false;
 
   nativeCheckInputs = [ unittestCheckHook ];
