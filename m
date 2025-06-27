From: "transcaffeine" <transcaffeine@finally.coffee>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] netbox_4_3: 4.3.2 -> 4.3.3
Date: Fri, 27 Jun 2025 15:54:34 +0000
Message-ID: <420568.patch.32fe7c58bac2@nixpkgs.nixlore.dev>
In-Reply-To: <420568@nixpkgs.nixlore.dev>
References: <420568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420568/commits/32fe7c58bac2de515885bcd0602b2a3c31464999
X-GitHub-Login: transcaffeine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release notes: https://github.com/netbox-community/netbox/releases/tag/v4.3.3
Full changelog: https://github.com/netbox-community/netbox/compare/v4.3.2...v4.3.3
---
 pkgs/by-name/ne/netbox_4_3/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ne/netbox_4_3/package.nix b/pkgs/by-name/ne/netbox_4_3/package.nix
index 878cfd3315e6..b8a1cf816045 100644
--- a/pkgs/by-name/ne/netbox_4_3/package.nix
+++ b/pkgs/by-name/ne/netbox_4_3/package.nix
@@ -16,14 +16,14 @@ let
 in
 py.pkgs.buildPythonApplication rec {
   pname = "netbox";
-  version = "4.3.2";
+  version = "4.3.3";
   pyproject = false;
 
   src = fetchFromGitHub {
     owner = "netbox-community";
     repo = "netbox";
     tag = "v${version}";
-    hash = "sha256-20X/0k60q2cPsWuz+qpgcfXGkg+A2k5qaWx6zHkmpWc=";
+    hash = "sha256-KmnTDTb3k8WtDN7sWjKOriG9i5dHY7BHXty6zPDqPqA=";
   };
 
   patches = [
