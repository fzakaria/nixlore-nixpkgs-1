From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dooit-extras: 0.2.0 -> 0.2.1
Date: Tue, 03 Jun 2025 07:09:07 +0000
Message-ID: <413504.patch.9a11225bbde5@nixpkgs.nixlore.dev>
In-Reply-To: <413504@nixpkgs.nixlore.dev>
References: <413504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413504/commits/9a11225bbde5373bc2ae3363f16c22c7ebe6839e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/dooit-extras/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/do/dooit-extras/package.nix b/pkgs/by-name/do/dooit-extras/package.nix
index ec68b74ba121..5cd863f26376 100644
--- a/pkgs/by-name/do/dooit-extras/package.nix
+++ b/pkgs/by-name/do/dooit-extras/package.nix
@@ -10,14 +10,14 @@ let
 in
 python3.pkgs.buildPythonPackage rec {
   pname = "dooit-extras";
-  version = "0.2.0";
+  version = "0.2.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "dooit-org";
     repo = "dooit-extras";
     tag = "v${version}";
-    hash = "sha256-ZBzzH8k4oC3ovLF9+9rzzFZaDDoOvcbX5NCh1WBedK4=";
+    hash = "sha256-h29lN32Qca8edF1aLhLxnV97MMEapX3Docc+CIEF6I4=";
   };
 
   build-system = with python3.pkgs; [ poetry-core ];
