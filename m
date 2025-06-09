From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] python3Packages.cogapp: enable pythonImportsCheck
Date: Mon, 09 Jun 2025 11:51:46 +0000
Message-ID: <415283.patch.0b731b4df092@nixpkgs.nixlore.dev>
In-Reply-To: <415283@nixpkgs.nixlore.dev>
References: <415283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415283/commits/0b731b4df092709d4b7f958e3caf2fc73808b7b5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cogapp/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/cogapp/default.nix b/pkgs/development/python-modules/cogapp/default.nix
index 85df789bd9e5..275db00dea5c 100644
--- a/pkgs/development/python-modules/cogapp/default.nix
+++ b/pkgs/development/python-modules/cogapp/default.nix
@@ -17,6 +17,8 @@ buildPythonPackage rec {
 
   build-system = [ setuptools ];
 
+  pythonImportsCheck = [ "cogapp" ];
+
   # there are no tests
   doCheck = false;
 
