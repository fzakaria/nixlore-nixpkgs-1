From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.azure-appconfiguration: fix typo
Date: Mon, 30 Dec 2024 15:36:09 +0000
Message-ID: <369429.patch.ce58eb372513@nixpkgs.nixlore.dev>
In-Reply-To: <369429@nixpkgs.nixlore.dev>
References: <369429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369429/commits/ce58eb372513c14de283b67e76f6df9d892091b1
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/azure-appconfiguration/default.nix           | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/azure-appconfiguration/default.nix b/pkgs/development/python-modules/azure-appconfiguration/default.nix
index 02d8447c12ad..d7614813c05b 100644
--- a/pkgs/development/python-modules/azure-appconfiguration/default.nix
+++ b/pkgs/development/python-modules/azure-appconfiguration/default.nix
@@ -11,7 +11,7 @@
 buildPythonPackage rec {
   pname = "azure-appconfiguration";
   version = "1.7.1";
-  pyporject = true;
+  pyproject = true;
 
   disabled = pythonOlder "3.7";
 
