From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.pymdstat: 0.4.2 -> 0.4.3
Date: Sat, 02 Nov 2024 10:07:40 +0000
Message-ID: <353075.patch.7565a22471e6@nixpkgs.nixlore.dev>
In-Reply-To: <353075@nixpkgs.nixlore.dev>
References: <353075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353075/commits/7565a22471e61f0d01d0077db712e0c2cb8ccfec
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/nicolargo/pymdstat/compare/v0.4.2...v0.4.3
---
 pkgs/development/python-modules/pymdstat/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pymdstat/default.nix b/pkgs/development/python-modules/pymdstat/default.nix
index ecc913b075b1..5ca16a3bc852 100644
--- a/pkgs/development/python-modules/pymdstat/default.nix
+++ b/pkgs/development/python-modules/pymdstat/default.nix
@@ -7,14 +7,14 @@
 
 buildPythonPackage rec {
   pname = "pymdstat";
-  version = "0.4.2";
+  version = "0.4.3";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "nicolargo";
     repo = pname;
     rev = "v${version}";
-    sha256 = "01hj8vyd9f7610sqvzphpr033rvnazbwvl11gi18ia3yqlnlncp0";
+    sha256 = "sha256-ifQZXc+it/UTltHc1ZL2zxJu7GvAxYzzmB4D+mCqEoE=";
   };
 
   checkPhase = ''
