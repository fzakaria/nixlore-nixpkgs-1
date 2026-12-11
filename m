From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.zeep: 4.3.3 -> 5.0.0
Date: Fri, 11 Dec 2026 20:35:37 +0000
Message-ID: <601017.patch.9bf10677a909@nixpkgs.nixlore.dev>
In-Reply-To: <601017@nixpkgs.nixlore.dev>
References: <601017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601017/commits/9bf10677a909435d912ab22bb7651311617a667f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/zeep/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/zeep/default.nix b/pkgs/development/python-modules/zeep/default.nix
index 8f6d7762d3bf..3bdb07a9e113 100644
--- a/pkgs/development/python-modules/zeep/default.nix
+++ b/pkgs/development/python-modules/zeep/default.nix
@@ -28,14 +28,14 @@
 
 buildPythonPackage rec {
   pname = "zeep";
-  version = "4.3.3";
+  version = "5.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "mvantellingen";
     repo = "python-zeep";
     tag = version;
-    hash = "sha256-0Mzvb86f1r07PCJqTy9CGUq9Zk2PtAsFfd3SmFlOayk=";
+    hash = "sha256-skDX4YApQKHq7AzSIG7p6WnOV4//pmw4Q6+ymUiUW+4=";
   };
 
   build-system = [ setuptools ];
