From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/development/python-modules/patchpy/default.nix
Date: Wed, 05 Jun 2024 07:50:52 +0000
Message-ID: <317377.patch.0c3b0a27b911@nixpkgs.nixlore.dev>
In-Reply-To: <317377@nixpkgs.nixlore.dev>
References: <317377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317377/commits/0c3b0a27b911d439235f16373d83a204350d90bb
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/patchpy/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/patchpy/default.nix b/pkgs/development/python-modules/patchpy/default.nix
index 64d900ef72f5..e66fb6169c74 100644
--- a/pkgs/development/python-modules/patchpy/default.nix
+++ b/pkgs/development/python-modules/patchpy/default.nix
@@ -14,7 +14,6 @@ buildPythonPackage rec {
 
   src = fetchPypi {
     inherit pname version;
-
     hash = "sha256-q+k9vYz5crCsBjI5QH7Xz3QVpntzrIXeO456dyrzf4I=";
   };
 
