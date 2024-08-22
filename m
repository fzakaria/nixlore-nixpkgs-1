From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 079/100] pythonPackages.clickhouse-driver: drop nose dependency
Date: Thu, 22 Aug 2024 10:52:27 +0000
Message-ID: <336519.patch.bd911c11c7b1@nixpkgs.nixlore.dev>
In-Reply-To: <336519@nixpkgs.nixlore.dev>
References: <336519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336519/commits/bd911c11c7b16a3c08eb783505973bbd2fddac36
X-GitHub-Login: RCoeurjoly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/clickhouse-driver/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/python-modules/clickhouse-driver/default.nix b/pkgs/development/python-modules/clickhouse-driver/default.nix
index 342b6954958c..6eb3013063f5 100644
--- a/pkgs/development/python-modules/clickhouse-driver/default.nix
+++ b/pkgs/development/python-modules/clickhouse-driver/default.nix
@@ -7,7 +7,6 @@
   freezegun,
   lz4,
   mock,
-  nose,
   pytestCheckHook,
   pytest-xdist,
   pytz,
@@ -45,7 +44,6 @@ buildPythonPackage rec {
   nativeCheckInputs = [
     freezegun
     mock
-    nose
     pytest-xdist
     pytestCheckHook
   ];
