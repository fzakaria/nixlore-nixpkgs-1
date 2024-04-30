From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.pytensor: remove numba-scipy dependency
Date: Tue, 30 Apr 2024 21:57:41 +0000
Message-ID: <308109.patch.8c1d0bd80ba5@nixpkgs.nixlore.dev>
In-Reply-To: <308109@nixpkgs.nixlore.dev>
References: <308109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308109/commits/8c1d0bd80ba5b85f4e9431f755cd98b5505692b7
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

numba-scipy was removed upstream just in time for the current release: https://github.com/pymc-devs/pytensor/pull/675
---
 pkgs/development/python-modules/pytensor/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/pytensor/default.nix b/pkgs/development/python-modules/pytensor/default.nix
index 5b281130f309..5d997cab0044 100644
--- a/pkgs/development/python-modules/pytensor/default.nix
+++ b/pkgs/development/python-modules/pytensor/default.nix
@@ -60,7 +60,6 @@ buildPythonPackage rec {
     jax
     jaxlib
     numba
-    numba-scipy
     pytest-mock
     pytestCheckHook
     tensorflow-probability
