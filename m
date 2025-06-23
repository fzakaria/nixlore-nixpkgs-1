From: "Marie Ramlow" <me@nycode.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] jetbrains: fix source/update.py nix-shell shebang
Date: Mon, 23 Jun 2025 14:38:26 +0000
Message-ID: <419284.patch.97622a09e01f@nixpkgs.nixlore.dev>
In-Reply-To: <419284@nixpkgs.nixlore.dev>
References: <419284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419284/commits/97622a09e01f8d1319d443c9d9a550b43ee58dc5
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/jetbrains/source/update.py | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/jetbrains/source/update.py b/pkgs/applications/editors/jetbrains/source/update.py
index e98e92e751fe..2cde548f811a 100755
--- a/pkgs/applications/editors/jetbrains/source/update.py
+++ b/pkgs/applications/editors/jetbrains/source/update.py
@@ -1,5 +1,5 @@
 #!/usr/bin/env nix-shell
-# ! nix-shell -i python3 -p python3 python3.pkgs.xmltodict
+#!nix-shell -i python3 -p python3 python3.pkgs.xmltodict
 import os
 import subprocess
 import pprint
