From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mitmproxy: relax some dependencies to fix build
Date: Sun, 09 Feb 2025 16:40:37 +0000
Message-ID: <380668.patch.e905ca924547@nixpkgs.nixlore.dev>
In-Reply-To: <380668@nixpkgs.nixlore.dev>
References: <380668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380668/commits/e905ca924547f8c9f664da5a0b0f0b92b982fc71
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mitmproxy/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/mitmproxy/default.nix b/pkgs/development/python-modules/mitmproxy/default.nix
index 6248d2e0d47e..2e7c2bf7848b 100644
--- a/pkgs/development/python-modules/mitmproxy/default.nix
+++ b/pkgs/development/python-modules/mitmproxy/default.nix
@@ -60,6 +60,8 @@ buildPythonPackage rec {
   pythonRelaxDeps = [
     "passlib"
     "protobuf"
+    "pyparsing"
+    "ruamel.yaml"
     "urwid"
   ];
 
