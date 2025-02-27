From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.celery-redbeat: 2.2.0 -> 2.3.2
Date: Thu, 27 Feb 2025 06:54:01 +0000
Message-ID: <385483.patch.01b8650e193b@nixpkgs.nixlore.dev>
In-Reply-To: <385483@nixpkgs.nixlore.dev>
References: <385483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385483/commits/01b8650e193b65947629bd255596bca5974e1e13
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/celery-redbeat/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/celery-redbeat/default.nix b/pkgs/development/python-modules/celery-redbeat/default.nix
index 5248595cc660..f79f5e94b4bf 100644
--- a/pkgs/development/python-modules/celery-redbeat/default.nix
+++ b/pkgs/development/python-modules/celery-redbeat/default.nix
@@ -14,14 +14,14 @@
 
 buildPythonPackage rec {
   pname = "celery-redbeat";
-  version = "2.2.0";
+  version = "2.3.2";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "sibson";
     repo = "redbeat";
     tag = "v${version}";
-    hash = "sha256-lAEbhRTp0jYrCgHaTvPrl+lW1NRezmmTqAnUmLdpVwY=";
+    hash = "sha256-nUVioETVIAjLPOmhBSf+bOUsYuV1C1VGwHz5KjbIjHc=";
   };
 
   propagatedBuildInputs = [
