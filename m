From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cve-bin-tool: 3.3 -> 3.4
Date: Sat, 21 Sep 2024 18:18:23 +0000
Message-ID: <343547.patch.ad7f769b27f1@nixpkgs.nixlore.dev>
In-Reply-To: <343547@nixpkgs.nixlore.dev>
References: <343547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343547/commits/ad7f769b27f1f091b8c2e080e56c073b16778fcb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/cve-bin-tool/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/security/cve-bin-tool/default.nix b/pkgs/tools/security/cve-bin-tool/default.nix
index 65d38a29d1f6..61ab636ae018 100644
--- a/pkgs/tools/security/cve-bin-tool/default.nix
+++ b/pkgs/tools/security/cve-bin-tool/default.nix
@@ -34,14 +34,14 @@
 
 buildPythonApplication rec {
   pname = "cve-bin-tool";
-  version = "3.3";
+  version = "3.4";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "intel";
     repo = "cve-bin-tool";
     rev = "refs/tags/v${version}";
-    hash = "sha256-A5w4U5EDX+UZWNMuz8GTOcubo8N2KfDlVV0aRNsO8/E=";
+    hash = "sha256-pv8XjKjZBUw5FmmUn1dakGeS1uw2xzF3wSIZOYQ2/3c=";
   };
 
   # Wants to open a sqlite database, access the internet, etc
