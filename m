From: "ToasterUwU" <Aki@ToasterUwU.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pyfa: 2.62.1 -> 2.62.2
Date: Fri, 28 Mar 2025 18:26:00 +0000
Message-ID: <394071.patch.016b81755c08@nixpkgs.nixlore.dev>
In-Reply-To: <394071@nixpkgs.nixlore.dev>
References: <394071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394071/commits/016b81755c08014028bdfc7ccc36f98f94fb3a17
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b445f0d6436fa0c3d2379b68aa9f7e50f8e33c41)
---
 pkgs/by-name/py/pyfa/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/py/pyfa/package.nix b/pkgs/by-name/py/pyfa/package.nix
index e0c7a25c7e37..fa7c5c7ddb1e 100644
--- a/pkgs/by-name/py/pyfa/package.nix
+++ b/pkgs/by-name/py/pyfa/package.nix
@@ -8,7 +8,7 @@
   gdk-pixbuf,
 }:
 let
-  version = "2.62.1";
+  version = "2.62.2";
 in
 python3Packages.buildPythonApplication rec {
   inherit version;
@@ -19,7 +19,7 @@ python3Packages.buildPythonApplication rec {
     owner = "pyfa-org";
     repo = "Pyfa";
     tag = "v${version}";
-    hash = "sha256-yNMqP4YsfwTrf92wizstBXiTbhxAwIFoml4CUecqjbo=";
+    hash = "sha256-7YFObKV4vXiTWgCfek7k4yVq7IG3JMtaB36Jhu7rGjk=";
   };
 
   build-system = [ python3Packages.setuptools ];
