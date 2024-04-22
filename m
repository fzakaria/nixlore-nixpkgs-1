From: "Daviddcc" <david.casier@aevoo.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update default.nix
Date: Mon, 22 Apr 2024 10:15:58 +0000
Message-ID: <305964.patch.123584db6e33@nixpkgs.nixlore.dev>
In-Reply-To: <305964@nixpkgs.nixlore.dev>
References: <305964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305964/commits/123584db6e3398c9317c83d1d9b822933f399083
X-GitHub-Login: dcasier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pypiserver/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/pypiserver/default.nix b/pkgs/development/python-modules/pypiserver/default.nix
index 6a032ea9350f..60de49cf6649 100644
--- a/pkgs/development/python-modules/pypiserver/default.nix
+++ b/pkgs/development/python-modules/pypiserver/default.nix
@@ -28,7 +28,6 @@ buildPythonPackage rec {
   };
 
   nativeBuildInputs = [
-    setuptools
     setuptools-git
     wheel
   ];
