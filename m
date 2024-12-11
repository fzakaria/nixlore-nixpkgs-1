From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] python312Packages.equinox: remove
Date: Wed, 11 Dec 2024 15:16:01 +0000
Message-ID: <364254.patch.307b8d135fc8@nixpkgs.nixlore.dev>
In-Reply-To: <364254@nixpkgs.nixlore.dev>
References: <364254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364254/commits/307b8d135fc8010d1ead8840f86e46faa4130fb0
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/equinox/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/equinox/default.nix b/pkgs/development/python-modules/equinox/default.nix
index 8b9b57a6c8b3..eefd4ba8c037 100644
--- a/pkgs/development/python-modules/equinox/default.nix
+++ b/pkgs/development/python-modules/equinox/default.nix
@@ -40,6 +40,10 @@ buildPythonPackage rec {
     typing-extensions
   ];
 
+  postCheck = ''
+    echo OUI
+  '';
+
   nativeCheckInputs = [
     beartype
     optax
