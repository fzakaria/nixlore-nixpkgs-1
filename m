From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.stravaweblib: 0.0.8 -> 0.0.9
Date: Sun, 20 Apr 2025 20:35:23 +0000
Message-ID: <400386.patch.5cea6106fad6@nixpkgs.nixlore.dev>
In-Reply-To: <400386@nixpkgs.nixlore.dev>
References: <400386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400386/commits/5cea6106fad6efdeee2cb3b73bcc17f805fdd394
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/stravaweblib/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/stravaweblib/default.nix b/pkgs/development/python-modules/stravaweblib/default.nix
index d3c11d917fcc..b550e3c0a3fb 100644
--- a/pkgs/development/python-modules/stravaweblib/default.nix
+++ b/pkgs/development/python-modules/stravaweblib/default.nix
@@ -15,13 +15,13 @@
 
 buildPythonPackage rec {
   pname = "stravaweblib";
-  version = "0.0.8";
+  version = "0.0.9";
 
   src = fetchFromGitHub {
     owner = "pR0Ps";
     repo = "stravaweblib";
     tag = "v${version}";
-    hash = "sha256-v54UeRjhoH0GN2AVFKRjqKJ6BYUXVATe2qoDk9P48oU=";
+    hash = "sha256-bKiQ06vQfngELuREje9KQd5JNl6gaoU5jvGOyj3Wyb0=";
   };
 
   build-system = [
