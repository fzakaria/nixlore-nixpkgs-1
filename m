From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.pytest-codspeed: fix typo
Date: Thu, 28 Nov 2024 08:44:25 +0000
Message-ID: <359793.patch.149f9897d5a6@nixpkgs.nixlore.dev>
In-Reply-To: <359793@nixpkgs.nixlore.dev>
References: <359793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359793/commits/149f9897d5a66f6f1936a57fd1c84125c49bf90b
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pytest-codspeed/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pytest-codspeed/default.nix b/pkgs/development/python-modules/pytest-codspeed/default.nix
index f8c88f44065f..edf811929e82 100644
--- a/pkgs/development/python-modules/pytest-codspeed/default.nix
+++ b/pkgs/development/python-modules/pytest-codspeed/default.nix
@@ -30,7 +30,7 @@ buildPythonPackage rec {
 
   build-system = [ hatchling ];
 
-  buildInput = [ pytest ];
+  buildInputs = [ pytest ];
 
   dependencies = [
     cffi
