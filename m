From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] python311Packages.parsedmarc: replace publicsuffix2 with publicsuffixlist
Date: Mon, 30 Oct 2023 06:46:32 +0000
Message-ID: <264305.patch.037aa356fcd1@nixpkgs.nixlore.dev>
In-Reply-To: <264305@nixpkgs.nixlore.dev>
References: <264305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264305/commits/037aa356fcd18f808cdd794925a82028f62ce3b0
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/parsedmarc/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/parsedmarc/default.nix b/pkgs/development/python-modules/parsedmarc/default.nix
index a7df20791397..5f1686902798 100644
--- a/pkgs/development/python-modules/parsedmarc/default.nix
+++ b/pkgs/development/python-modules/parsedmarc/default.nix
@@ -22,7 +22,7 @@
 , mailsuite
 , msgraph-core
 , nixosTests
-, publicsuffix2
+, publicsuffixlist
 , pythonOlder
 , requests
 , tqdm
@@ -76,7 +76,7 @@ buildPythonPackage rec {
     lxml
     mailsuite
     msgraph-core
-    publicsuffix2
+    publicsuffixlist
     requests
     tqdm
     urllib3
