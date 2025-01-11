From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] smbmap: 1.10.5 -> 1.10.7
Date: Sat, 11 Jan 2025 00:35:57 +0000
Message-ID: <372800.patch.373a040ceb7f@nixpkgs.nixlore.dev>
In-Reply-To: <372800@nixpkgs.nixlore.dev>
References: <372800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372800/commits/373a040ceb7f795d469f49841538b1f62669ebb5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sm/smbmap/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sm/smbmap/package.nix b/pkgs/by-name/sm/smbmap/package.nix
index e0d9dccc9d22..1cccdda3e463 100644
--- a/pkgs/by-name/sm/smbmap/package.nix
+++ b/pkgs/by-name/sm/smbmap/package.nix
@@ -6,14 +6,14 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "smbmap";
-  version = "1.10.5";
+  version = "1.10.7";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ShawnDEvans";
     repo = "smbmap";
     tag = "v${version}";
-    hash = "sha256-xeQ3o0Pt4eDeMnSJKdEJfHhA0oPiD7tmX9TQAb3b9I8=";
+    hash = "sha256-HF1O9iX1rqAVegHFkBychoMta04uEzN3gkIF4StgggQ=";
   };
 
   build-system = with python3.pkgs; [ setuptools ];
