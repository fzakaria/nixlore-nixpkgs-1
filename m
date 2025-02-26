From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.gym: replace hyphon81 by GaetanLepage as maintainer
Date: Wed, 26 Feb 2025 07:00:59 +0000
Message-ID: <385183.patch.6e0b6f7bf4b8@nixpkgs.nixlore.dev>
In-Reply-To: <385183@nixpkgs.nixlore.dev>
References: <385183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385183/commits/6e0b6f7bf4b83ab5dfb6401ceaa150940b259d0e
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/gym/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/gym/default.nix b/pkgs/development/python-modules/gym/default.nix
index 598ac1c6f09b..d93d392314fb 100644
--- a/pkgs/development/python-modules/gym/default.nix
+++ b/pkgs/development/python-modules/gym/default.nix
@@ -124,6 +124,6 @@ buildPythonPackage rec {
     description = "Toolkit for developing and comparing your reinforcement learning agents";
     homepage = "https://www.gymlibrary.dev/";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ hyphon81 ];
+    maintainers = with lib.maintainers; [ GaetanLepage ];
   };
 }
