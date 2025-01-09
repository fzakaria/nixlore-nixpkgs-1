From: "Marie Ramlow" <me@nycode.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] jetbrains: fix build_maven.py shebang
Date: Thu, 09 Jan 2025 20:33:52 +0000
Message-ID: <372473.patch.fa33a4813c15@nixpkgs.nixlore.dev>
In-Reply-To: <372473@nixpkgs.nixlore.dev>
References: <372473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372473/commits/fa33a4813c15538465e85dad253ba4269eaac333
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 6299c4da50d7138ef1b410814378e77baf78fa30)
---
 pkgs/applications/editors/jetbrains/source/build_maven.py | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/jetbrains/source/build_maven.py b/pkgs/applications/editors/jetbrains/source/build_maven.py
index f70a99787cd9..189ec3f49c4b 100755
--- a/pkgs/applications/editors/jetbrains/source/build_maven.py
+++ b/pkgs/applications/editors/jetbrains/source/build_maven.py
@@ -1,5 +1,5 @@
 #!/usr/bin/env nix-shell
-# ! nix-shell -i python3 -p python3 python3.pkgs.xmltodict
+#! nix-shell -i python3 -p python3 python3.pkgs.xmltodict
 import os
 from argparse import ArgumentParser
 from xmltodict import parse
