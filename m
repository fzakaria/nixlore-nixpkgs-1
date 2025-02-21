From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] isponsorblocktv: 2.2.1 -> 2.3.0
Date: Fri, 21 Feb 2025 12:08:57 +0000
Message-ID: <383910.patch.bedb979fe7c1@nixpkgs.nixlore.dev>
In-Reply-To: <383910@nixpkgs.nixlore.dev>
References: <383910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383910/commits/bedb979fe7c13d17e7ee56f1196110c8dfec3735
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/is/isponsorblocktv/pypackage.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/is/isponsorblocktv/pypackage.nix b/pkgs/by-name/is/isponsorblocktv/pypackage.nix
index 788f52221b63..8d87544162ef 100644
--- a/pkgs/by-name/is/isponsorblocktv/pypackage.nix
+++ b/pkgs/by-name/is/isponsorblocktv/pypackage.nix
@@ -18,13 +18,13 @@
 }:
 buildPythonApplication rec {
   pname = "iSponsorBlockTV";
-  version = "2.2.1";
+  version = "2.3.0";
 
   src = fetchFromGitHub {
     owner = "dmunozv04";
     repo = "iSponsorBlockTV";
-    rev = "v${version}";
-    hash = "sha256-v5NF6o+9IxusYNebs2a9fgHCHZNN9hHLQurujhmdsgU=";
+    tag = "v${version}";
+    hash = "sha256-vH/di/jqiSBGgJXEk5Umltu+lUJQJQgWL1Cm41qRNRc=";
   };
 
   pyproject = true;
