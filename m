From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.samsungtvws: 2.7.0 -> 2.7.2
Date: Fri, 06 Dec 2024 12:50:58 +0000
Message-ID: <362397.patch.c4cfde7078ee@nixpkgs.nixlore.dev>
In-Reply-To: <362397@nixpkgs.nixlore.dev>
References: <362397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362397/commits/c4cfde7078eea20623955dc3909ba481e279fae8
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/xchwarze/samsung-tv-ws-api/compare/refs/tags/v2.7.0...v2.7.2

Changelog: https://github.com/xchwarze/samsung-tv-ws-api/releases/tag/v2.7.2
---
 pkgs/development/python-modules/samsungtvws/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/samsungtvws/default.nix b/pkgs/development/python-modules/samsungtvws/default.nix
index db35c0a269de..bab6de96b59b 100644
--- a/pkgs/development/python-modules/samsungtvws/default.nix
+++ b/pkgs/development/python-modules/samsungtvws/default.nix
@@ -24,7 +24,7 @@
 
 buildPythonPackage rec {
   pname = "samsungtvws";
-  version = "2.7.0";
+  version = "2.7.2";
   format = "setuptools";
   disabled = isPy27;
 
@@ -32,7 +32,7 @@ buildPythonPackage rec {
     owner = "xchwarze";
     repo = "samsung-tv-ws-api";
     rev = "refs/tags/v${version}";
-    hash = "sha256-HwpshNwWZQ5dIS7IaJJ5VaE1bERcX79B/Mu4ISkyDJo=";
+    hash = "sha256-CU59Kg8kSEE71x6wifCKCaVFdaMftodtkrAOpD+qvWY=";
   };
 
   propagatedBuildInputs = [
