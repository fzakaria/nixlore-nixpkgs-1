From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.iocsearcher: 2.4.3-unstable-2024-10-08 -> 2.4.8
Date: Wed, 25 Dec 2024 22:00:48 +0000
Message-ID: <368210.patch.d294eeaf5bad@nixpkgs.nixlore.dev>
In-Reply-To: <368210@nixpkgs.nixlore.dev>
References: <368210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368210/commits/d294eeaf5bad0fc460311fd2c0f2513551e71af7
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/malicialab/iocsearcher/compare/be29cb4090284155b49a358e7fe2d24371b6a981...v2.4.8

Changelog: https://github.com/malicialab/iocsearcher/releases/tag/v2.4.8
---
 pkgs/development/python-modules/iocsearcher/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/iocsearcher/default.nix b/pkgs/development/python-modules/iocsearcher/default.nix
index 7e4c1105f923..9ac6430c5b0e 100644
--- a/pkgs/development/python-modules/iocsearcher/default.nix
+++ b/pkgs/development/python-modules/iocsearcher/default.nix
@@ -22,7 +22,7 @@
 
 buildPythonPackage rec {
   pname = "iocsearcher";
-  version = "2.4.3-unstable-2024-10-08";
+  version = "2.4.8";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
