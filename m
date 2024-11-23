From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.mitmproxy: relax passlib
Date: Sat, 23 Nov 2024 10:36:27 +0000
Message-ID: <358379.patch.efde33b7e056@nixpkgs.nixlore.dev>
In-Reply-To: <358379@nixpkgs.nixlore.dev>
References: <358379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358379/commits/efde33b7e05666af17d83bd768200fea46d2de26
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #355902

(cherry picked from commit 46fe4454eb326e160fb1a94248e87dcb7c067926)
---
 pkgs/development/python-modules/mitmproxy/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/mitmproxy/default.nix b/pkgs/development/python-modules/mitmproxy/default.nix
index 93a77b49a8e2..be1d7f8f23fb 100644
--- a/pkgs/development/python-modules/mitmproxy/default.nix
+++ b/pkgs/development/python-modules/mitmproxy/default.nix
@@ -57,8 +57,8 @@ buildPythonPackage rec {
     hash = "sha256-f5TudaLlHtIMAvS7s5mWgqpdi7/vWNF0EdlYNuG67hM=";
   };
 
-
   pythonRelaxDeps = [
+    "passlib"
     "protobuf"
     "urwid"
   ];
