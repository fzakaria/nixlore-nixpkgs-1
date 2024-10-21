From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] exo: 0-unstable-2024-10-09 -> 0-unstable-2024-10-21
Date: Mon, 21 Oct 2024 08:26:14 +0000
Message-ID: <350184.patch.d1e6b4455683@nixpkgs.nixlore.dev>
In-Reply-To: <350184@nixpkgs.nixlore.dev>
References: <350184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350184/commits/d1e6b4455683ffc2dfdf5a0cf56a337004e4db36
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ex/exo/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ex/exo/package.nix b/pkgs/by-name/ex/exo/package.nix
index fb2bfbe7b18a..a346ef87102f 100644
--- a/pkgs/by-name/ex/exo/package.nix
+++ b/pkgs/by-name/ex/exo/package.nix
@@ -6,14 +6,14 @@
 }:
 python3Packages.buildPythonApplication {
   pname = "exo";
-  version = "0-unstable-2024-10-09";
+  version = "0-unstable-2024-10-21";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "exo-explore";
     repo = "exo";
-    rev = "c1a26cd7fa447b2802a4bececfd7cb9d316c0600";
-    hash = "sha256-jtcfGmk03Yf5IaswIvi6N9oMXzNPYlJBf4WMLkogUVo=";
+    rev = "82a708f974b9a720e127c38a383f22e129be6373";
+    hash = "sha256-BhhcYOipdLAviTzWRdNLMMPiND4mYv9Mkn8/yxo0vXY=";
   };
 
   build-system = with python3Packages; [ setuptools ];
