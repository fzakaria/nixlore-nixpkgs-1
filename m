From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.git-filter-repo: 2.45.0 -> 2.47.0
Date: Wed, 04 Dec 2024 14:12:58 +0000
Message-ID: <361770.patch.2179c422dc30@nixpkgs.nixlore.dev>
In-Reply-To: <361770@nixpkgs.nixlore.dev>
References: <361770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361770/commits/2179c422dc306f6def76faa364c4a199beaaed5e
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/newren/git-filter-repo/releases/tag/v2.47.0
---
 pkgs/development/python-modules/git-filter-repo/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/git-filter-repo/default.nix b/pkgs/development/python-modules/git-filter-repo/default.nix
index af9b80ad38b6..a6dc430685f5 100644
--- a/pkgs/development/python-modules/git-filter-repo/default.nix
+++ b/pkgs/development/python-modules/git-filter-repo/default.nix
@@ -11,7 +11,7 @@
 
 buildPythonPackage rec {
   pname = "git-filter-repo";
-  version = "2.45.0";
+  version = "2.47.0";
   docs_version = "71d71d4be238628bf9cb9b27be79b8bb824ed1a9";
   pyproject = true;
 
@@ -20,7 +20,7 @@ buildPythonPackage rec {
   src = fetchPypi {
     pname = "git_filter_repo";
     inherit version;
-    hash = "sha256-L6gP+NpUOCpuGJvBUi3Jhu56UqvL6eKBkvc8D2yLXqk=";
+    hash = "sha256-QRsn5ooIDAemnCM8tSbbwthIsJpy8QR39ERN0IIs8pA=";
   };
 
   docs = fetchFromGitHub {
