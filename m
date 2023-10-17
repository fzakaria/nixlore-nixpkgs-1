From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python311Packages.pyeclib: unstable-2022-03-11 -> 1.6.1
Date: Tue, 17 Oct 2023 06:00:12 +0000
Message-ID: <261572.patch.b80bce9d91f2@nixpkgs.nixlore.dev>
In-Reply-To: <261572@nixpkgs.nixlore.dev>
References: <261572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261572/commits/b80bce9d91f2e03302e968e512c4ca2ce1806d56
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/openstack/pyeclib/compare/b50040969a03f7566ffcb468336e875d21486113...1.6.1

Changelog: https://github.com/openstack/pyeclib/blob/1.6.1/ChangeLog
---
 pkgs/development/python-modules/pyeclib/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/pyeclib/default.nix b/pkgs/development/python-modules/pyeclib/default.nix
index b9061f3a5d2b..5944131615b8 100644
--- a/pkgs/development/python-modules/pyeclib/default.nix
+++ b/pkgs/development/python-modules/pyeclib/default.nix
@@ -2,13 +2,13 @@
 
 buildPythonPackage rec {
   pname = "pyeclib";
-  version = "unstable-2022-03-11";
+  version = "1.6.1";
 
   src = fetchFromGitHub {
     owner = "openstack";
     repo = "pyeclib";
-    rev = "b50040969a03f7566ffcb468336e875d21486113";
-    hash = "sha256-nYYjocStC0q/MC6pum3J4hlXiu/R5xODwIE97Ho3iEY=";
+    rev = "refs/tags/${version}";
+    hash = "sha256-pa3majZ68+DQGtgGCpZVRshof+w9jvpxreo4dkckLXk=";
   };
 
   postPatch = ''
