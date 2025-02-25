From: "Luflosi" <luflosi@luflosi.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.humanize: 4.11.0 -> 4.12.1
Date: Tue, 25 Feb 2025 12:39:20 +0000
Message-ID: <385003.patch.b01140c46b56@nixpkgs.nixlore.dev>
In-Reply-To: <385003@nixpkgs.nixlore.dev>
References: <385003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385003/commits/b01140c46b563f35a49347669dfd73f74b2ef29e
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/python-humanize/humanize/releases/tag/4.12.0
https://github.com/python-humanize/humanize/releases/tag/4.12.1
---
 pkgs/development/python-modules/humanize/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/humanize/default.nix b/pkgs/development/python-modules/humanize/default.nix
index e516d11cac01..7017be60e707 100644
--- a/pkgs/development/python-modules/humanize/default.nix
+++ b/pkgs/development/python-modules/humanize/default.nix
@@ -13,16 +13,16 @@
 
 buildPythonPackage rec {
   pname = "humanize";
-  version = "4.11.0";
+  version = "4.12.1";
   format = "pyproject";
 
   disabled = pythonOlder "3.9";
 
   src = fetchFromGitHub {
     owner = "python-humanize";
-    repo = pname;
+    repo = "humanize";
     tag = version;
-    hash = "sha256-C6u7t7RedInHJtN4yHli22Wc7llnrxn4YeKssyQ+hS4=";
+    hash = "sha256-sj7c44KQ5jGkmans2EyAn9qMS4+GGu3hcSt7PRiTGKk=";
   };
 
   nativeBuildInputs = [
