From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.pytest-recording: 0.13.2 -> 0.13.3
Date: Thu, 01 May 2025 08:00:49 +0000
Message-ID: <403240.patch.b155e924d6a6@nixpkgs.nixlore.dev>
In-Reply-To: <403240@nixpkgs.nixlore.dev>
References: <403240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403240/commits/b155e924d6a697a8e42d33bf776ee66f74d2de2b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pytest-recording/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pytest-recording/default.nix b/pkgs/development/python-modules/pytest-recording/default.nix
index 01f8ef05d85b..d2747e959d41 100644
--- a/pkgs/development/python-modules/pytest-recording/default.nix
+++ b/pkgs/development/python-modules/pytest-recording/default.nix
@@ -16,14 +16,14 @@
 
 buildPythonPackage rec {
   pname = "pytest-recording";
-  version = "0.13.2";
+  version = "0.13.3";
   format = "pyproject";
 
   src = fetchFromGitHub {
     owner = "kiwicom";
     repo = "pytest-recording";
     tag = "v${version}";
-    hash = "sha256-C6uNp3knKKY0AX7fQYU85N82L6kyyO4HcExTz1bBtpE=";
+    hash = "sha256-CBJkz4JaeU4G4BrPPWgw5B/oQHAonzZer4sAWBooacg=";
   };
 
   buildInputs = [
