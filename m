From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.refoss-ha: 1.2.4 -> 1.2.5
Date: Mon, 02 Dec 2024 14:56:16 +0000
Message-ID: <361115.patch.8622e1001983@nixpkgs.nixlore.dev>
In-Reply-To: <361115@nixpkgs.nixlore.dev>
References: <361115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361115/commits/8622e1001983768680f30995ca937bf0da6ce2bb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/refoss-ha/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/refoss-ha/default.nix b/pkgs/development/python-modules/refoss-ha/default.nix
index e8564038e94e..4d6714c14337 100644
--- a/pkgs/development/python-modules/refoss-ha/default.nix
+++ b/pkgs/development/python-modules/refoss-ha/default.nix
@@ -7,14 +7,14 @@
 
 buildPythonPackage rec {
   pname = "refoss-ha";
-  version = "1.2.4";
+  version = "1.2.5";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ashionky";
     repo = "refoss_ha";
     rev = "refs/tags/v${version}";
-    hash = "sha256-DFP2lEZkjW5L94CnhJS04ydM66gnKzvgpiXOAejs768=";
+    hash = "sha256-HLPTXE16PizldeURVmoxcRVci12lc1PsCKH+gA1hr8Y=";
   };
 
   build-system = [ setuptools ];
