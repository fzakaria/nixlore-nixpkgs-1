From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] asteroid-filterbanks: remove pre-commit dependency
Date: Tue, 26 Nov 2024 18:12:43 +0000
Message-ID: <359359.patch.db1882eb9b28@nixpkgs.nixlore.dev>
In-Reply-To: <359359@nixpkgs.nixlore.dev>
References: <359359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359359/commits/db1882eb9b28c8c024c5bfadc28e16ab320f1f24
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/asteroid-filterbanks/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/python-modules/asteroid-filterbanks/default.nix b/pkgs/development/python-modules/asteroid-filterbanks/default.nix
index e7dc0cba9798..7d9572365959 100644
--- a/pkgs/development/python-modules/asteroid-filterbanks/default.nix
+++ b/pkgs/development/python-modules/asteroid-filterbanks/default.nix
@@ -8,7 +8,6 @@
   coverage,
   librosa,
   numpy,
-  pre-commit,
   pytest,
   scipy,
   torch,
@@ -36,7 +35,6 @@ buildPythonPackage rec {
     coverage
     librosa
     numpy
-    pre-commit
     pytest
     scipy
     torch
