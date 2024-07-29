From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.clickhouse-driver: drop nose dependency
Date: Mon, 29 Jul 2024 23:35:18 +0000
Message-ID: <330959.patch.f435d213981e@nixpkgs.nixlore.dev>
In-Reply-To: <330959@nixpkgs.nixlore.dev>
References: <330959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330959/commits/f435d213981efdc35d7b4678527d10bac4b5b650
X-GitHub-Login: Sigmanificient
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
