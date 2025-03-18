From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.oci: remove adamcstephens as maintainer
Date: Tue, 18 Mar 2025 12:26:12 +0000
Message-ID: <390951.patch.6d5e9926db50@nixpkgs.nixlore.dev>
In-Reply-To: <390951@nixpkgs.nixlore.dev>
References: <390951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390951/commits/6d5e9926db5051acb47c030ecb18a936dfbbfd14
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/oci/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/oci/default.nix b/pkgs/development/python-modules/oci/default.nix
index 59de6db60323..ef50eaf7876e 100644
--- a/pkgs/development/python-modules/oci/default.nix
+++ b/pkgs/development/python-modules/oci/default.nix
@@ -53,7 +53,6 @@ buildPythonPackage rec {
       upl
     ];
     maintainers = with lib.maintainers; [
-      adamcstephens
       ilian
     ];
   };
