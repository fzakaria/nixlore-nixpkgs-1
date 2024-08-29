From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.mitmproxy: relax protobuf dependency
Date: Thu, 29 Aug 2024 11:10:49 +0000
Message-ID: <338157.patch.2959099d2f97@nixpkgs.nixlore.dev>
In-Reply-To: <338157@nixpkgs.nixlore.dev>
References: <338157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338157/commits/2959099d2f97ac694dc6749014ec1b3c3be28436
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mitmproxy/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/mitmproxy/default.nix b/pkgs/development/python-modules/mitmproxy/default.nix
index b50216ece8ad..2c4d1da6e629 100644
--- a/pkgs/development/python-modules/mitmproxy/default.nix
+++ b/pkgs/development/python-modules/mitmproxy/default.nix
@@ -59,6 +59,7 @@ buildPythonPackage rec {
 
 
   pythonRelaxDeps = [
+    "protobuf"
     "urwid"
   ];
 
