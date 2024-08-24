From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] coursera-dl: depends on distutils
Date: Sat, 24 Aug 2024 01:51:45 +0000
Message-ID: <336913.patch.12f1f6fe2a49@nixpkgs.nixlore.dev>
In-Reply-To: <336913@nixpkgs.nixlore.dev>
References: <336913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336913/commits/12f1f6fe2a4944816f3357032b8b23de949e8f14
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/coursera-dl/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/misc/coursera-dl/default.nix b/pkgs/applications/misc/coursera-dl/default.nix
index 67848ea9354e..74ba29dfa946 100644
--- a/pkgs/applications/misc/coursera-dl/default.nix
+++ b/pkgs/applications/misc/coursera-dl/default.nix
@@ -56,6 +56,7 @@ python3.pkgs.buildPythonApplication rec {
     attrs
     beautifulsoup4
     configargparse
+    distutils
     keyring
     pyasn1
     requests
