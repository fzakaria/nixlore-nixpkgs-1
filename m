From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] fedifetcher: add missing dep from last update
Date: Wed, 18 Sep 2024 12:33:08 +0000
Message-ID: <342789.patch.d6b24c590f2e@nixpkgs.nixlore.dev>
In-Reply-To: <342789@nixpkgs.nixlore.dev>
References: <342789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342789/commits/d6b24c590f2e6441af7c8aa95965c793575cd2fe
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/fedifetcher/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/misc/fedifetcher/default.nix b/pkgs/tools/misc/fedifetcher/default.nix
index dbdf514dbb90..91d39d4d1f27 100644
--- a/pkgs/tools/misc/fedifetcher/default.nix
+++ b/pkgs/tools/misc/fedifetcher/default.nix
@@ -16,6 +16,7 @@ python3.pkgs.buildPythonApplication rec {
     defusedxml
     python-dateutil
     requests
+    xxhash
   ];
 
   installPhase = ''
