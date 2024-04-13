From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.oncalendar: 1.0 -> 1.1
Date: Sat, 13 Apr 2024 07:08:03 +0000
Message-ID: <303789.patch.1d9a0f56f488@nixpkgs.nixlore.dev>
In-Reply-To: <303789@nixpkgs.nixlore.dev>
References: <303789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303789/commits/1d9a0f56f488a2ad1c8ad7492075b4255bdb53be
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/oncalendar/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/oncalendar/default.nix b/pkgs/development/python-modules/oncalendar/default.nix
index 5b4920a6cef7..f37261a058bd 100644
--- a/pkgs/development/python-modules/oncalendar/default.nix
+++ b/pkgs/development/python-modules/oncalendar/default.nix
@@ -6,13 +6,13 @@
 
 buildPythonPackage rec {
   pname = "oncalendar";
-  version = "1.0";
+  version = "1.1";
 
   src = fetchFromGitHub {
     owner = "cuu508";
     repo = "oncalendar";
     rev = "refs/tags/v${version}";
-    hash = "sha256-eQYxOnL4/TJbY/nijcPl8TqK2MrwcdISKGfZQoI7828=";
+    hash = "sha256-MPKzC2QYA3tWxg19URKheAbPaiS0jXP96xR0Hyl58V0=";
   };
 
   nativeBuildInputs = [ pytestCheckHook ];
