From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.bracex: drop support for python 3.8
Date: Thu, 26 Jun 2025 06:58:24 +0000
Message-ID: <420131.patch.0b960f70b8d3@nixpkgs.nixlore.dev>
In-Reply-To: <420131@nixpkgs.nixlore.dev>
References: <420131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420131/commits/0b960f70b8d3786fa13ed882e7c26835c1e05ae1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/bracex/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/bracex/default.nix b/pkgs/development/python-modules/bracex/default.nix
index 6c65ccf0986d..da150d316a10 100644
--- a/pkgs/development/python-modules/bracex/default.nix
+++ b/pkgs/development/python-modules/bracex/default.nix
@@ -11,7 +11,7 @@ buildPythonPackage rec {
   pname = "bracex";
   version = "2.6";
   format = "pyproject";
-  disabled = pythonOlder "3.8";
+  disabled = pythonOlder "3.9";
 
   src = fetchPypi {
     inherit pname version;
