From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] harlequin: 1.25.2-unstable-2024-12-30 -> 1.25.2
Date: Tue, 14 Jan 2025 14:13:11 +0000
Message-ID: <373748.patch.28314d60ea33@nixpkgs.nixlore.dev>
In-Reply-To: <373748@nixpkgs.nixlore.dev>
References: <373748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373748/commits/28314d60ea3364d7e37b848e384280a7a2d51b7f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ha/harlequin/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ha/harlequin/package.nix b/pkgs/by-name/ha/harlequin/package.nix
index 5d1f79fd4144..9d5ce05c473b 100644
--- a/pkgs/by-name/ha/harlequin/package.nix
+++ b/pkgs/by-name/ha/harlequin/package.nix
@@ -10,7 +10,7 @@
 }:
 python3Packages.buildPythonApplication rec {
   pname = "harlequin";
-  version = "1.25.2-unstable-2024-12-30";
+  version = "1.25.2";
   pyproject = true;
 
   src = fetchFromGitHub {
