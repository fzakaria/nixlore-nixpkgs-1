From: "pavankumar" <katakampavan.btech@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] harlequin-mysql: fixing Format
Date: Mon, 04 Nov 2024 11:59:54 +0000
Message-ID: <353633.patch.952757e3986f@nixpkgs.nixlore.dev>
In-Reply-To: <353633@nixpkgs.nixlore.dev>
References: <353633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353633/commits/952757e3986f616ed14adb9f0e8edb01f5db8ef0
X-GitHub-Login: knvpk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/harlequin-mysql/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/harlequin-mysql/default.nix b/pkgs/development/python-modules/harlequin-mysql/default.nix
index b08ca5a85eda..241015118593 100644
--- a/pkgs/development/python-modules/harlequin-mysql/default.nix
+++ b/pkgs/development/python-modules/harlequin-mysql/default.nix
@@ -29,7 +29,6 @@ buildPythonPackage rec {
     "mysql-connector-python"
   ];
 
-
   # To prevent circular dependency
   # as harlequin-mysql requires harlequin which requires harlequin-mysql
   doCheck = false;
