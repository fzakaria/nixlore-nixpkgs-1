From: =?utf-8?q?Felix_Schr=C3=B6ter?= <dev@felschr.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.drf-nested-routers: add meta.changelog
Date: Mon, 26 May 2025 23:41:10 +0000
Message-ID: <411260.patch.d7650693efe2@nixpkgs.nixlore.dev>
In-Reply-To: <411260@nixpkgs.nixlore.dev>
References: <411260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411260/commits/d7650693efe20e27700ce4331305ff96dbd62160
X-GitHub-Login: felschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/drf-nested-routers/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/drf-nested-routers/default.nix b/pkgs/development/python-modules/drf-nested-routers/default.nix
index dc7049700e25..e7ed06183786 100644
--- a/pkgs/development/python-modules/drf-nested-routers/default.nix
+++ b/pkgs/development/python-modules/drf-nested-routers/default.nix
@@ -33,6 +33,7 @@ buildPythonPackage rec {
 
   meta = with lib; {
     homepage = "https://github.com/alanjds/drf-nested-routers";
+    changelog = "https://github.com/alanjds/drf-nested-routers/blob/v${version}/CHANGELOG.md";
     description = "Provides routers and fields to create nested resources in the Django Rest Framework";
     license = licenses.asl20;
     maintainers = with maintainers; [ felschr ];
