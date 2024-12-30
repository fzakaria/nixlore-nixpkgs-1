From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.appdirs: fix typo
Date: Mon, 30 Dec 2024 15:17:29 +0000
Message-ID: <369422.patch.f5ffbb61db45@nixpkgs.nixlore.dev>
In-Reply-To: <369422@nixpkgs.nixlore.dev>
References: <369422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369422/commits/f5ffbb61db45bf01ba062eab1ed69c888a31ff3e
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/appdirs/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/appdirs/default.nix b/pkgs/development/python-modules/appdirs/default.nix
index d3e71a5f9051..7b041139a171 100644
--- a/pkgs/development/python-modules/appdirs/default.nix
+++ b/pkgs/development/python-modules/appdirs/default.nix
@@ -10,7 +10,7 @@
 buildPythonPackage rec {
   pname = "appdirs";
   version = "1.4.4";
-  pypoject = true;
+  pyproject = true;
 
   disabled = pythonOlder "3.8";
 
