From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.ipython: update meta.homepage
Date: Sat, 26 Apr 2025 09:12:28 +0000
Message-ID: <401977.patch.b1c6aaf870d1@nixpkgs.nixlore.dev>
In-Reply-To: <401977@nixpkgs.nixlore.dev>
References: <401977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401977/commits/b1c6aaf870d184f1b828ddfc146048d8f12306ad
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The previous webpage hasn't been updated since v7.
---
 pkgs/development/python-modules/ipython/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/ipython/default.nix b/pkgs/development/python-modules/ipython/default.nix
index 24b01c759570..a07ce0269f45 100644
--- a/pkgs/development/python-modules/ipython/default.nix
+++ b/pkgs/development/python-modules/ipython/default.nix
@@ -101,7 +101,7 @@ buildPythonPackage rec {
   meta = {
     description = "IPython: Productive Interactive Computing";
     downloadPage = "https://github.com/ipython/ipython/";
-    homepage = "https://ipython.org/";
+    homepage = "https://ipython.readthedocs.io/en/stable/";
     changelog = "https://github.com/ipython/ipython/blob/${version}/docs/source/whatsnew/version${lib.versions.major version}.rst";
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ bjornfor ];
