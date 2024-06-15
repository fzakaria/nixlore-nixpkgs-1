From: "Phillip Cloud" <417981+cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python39.pkgs.hatch-vcs: better comment
Date: Sat, 15 Jun 2024 12:05:37 +0000
Message-ID: <320039.patch.22fb37d6190c@nixpkgs.nixlore.dev>
In-Reply-To: <320039@nixpkgs.nixlore.dev>
References: <320039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320039/commits/22fb37d6190cae4db6485a01b56b9e4d88f20967
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/hatch-vcs/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/hatch-vcs/default.nix b/pkgs/development/python-modules/hatch-vcs/default.nix
index e08a1dcc82e0..0f3308445604 100644
--- a/pkgs/development/python-modules/hatch-vcs/default.nix
+++ b/pkgs/development/python-modules/hatch-vcs/default.nix
@@ -38,7 +38,7 @@ buildPythonPackage rec {
     # incompatible with setuptools-scm>=7
     # https://github.com/ofek/hatch-vcs/issues/8
     "test_write"
-    # https://github.com/pypa/setuptools_scm/issues/1038, fixed in 8.1.0
+    # https://github.com/pypa/setuptools_scm/issues/1038, fixed in setuptools_scm@8.1.0
     "test_basic"
     "test_root"
     "test_metadata"
