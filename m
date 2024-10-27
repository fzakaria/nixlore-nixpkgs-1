From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.nexusformat: 1.0.6 -> 1.0.7
Date: Sun, 27 Oct 2024 03:44:54 +0000
Message-ID: <351557.patch.ca5590df32b5@nixpkgs.nixlore.dev>
In-Reply-To: <351557@nixpkgs.nixlore.dev>
References: <351557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351557/commits/ca5590df32b5cf54fd94711f3c3ddbb10c5aa3ef
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/nexusformat/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/nexusformat/default.nix b/pkgs/development/python-modules/nexusformat/default.nix
index 7a9ea2e698be..0c92f822f761 100644
--- a/pkgs/development/python-modules/nexusformat/default.nix
+++ b/pkgs/development/python-modules/nexusformat/default.nix
@@ -19,10 +19,10 @@
 
 buildPythonPackage rec {
   pname = "nexusformat";
-  version = "1.0.6";
+  version = "1.0.7";
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-UxU3PA/2r/uamdysbfC0L2JinHgfkXhssHIo2hf3zlA=";
+    hash = "sha256-SSS6LTOdqLTHNGpBRO7UELF9qJb/sG8EwrE/azxk7wM=";
   };
 
   pyproject = true;
