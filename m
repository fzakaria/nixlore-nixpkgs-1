From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.dmt-core: add ngi team
Date: Mon, 07 Jul 2025 05:04:16 +0000
Message-ID: <423104.patch.7eeac86de8d2@nixpkgs.nixlore.dev>
In-Reply-To: <423104@nixpkgs.nixlore.dev>
References: <423104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423104/commits/7eeac86de8d2b12689de3f16e1e315290279c273
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/dmt-core/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/dmt-core/default.nix b/pkgs/development/python-modules/dmt-core/default.nix
index 1a3532ec36bd..bbbc9cdd1d86 100644
--- a/pkgs/development/python-modules/dmt-core/default.nix
+++ b/pkgs/development/python-modules/dmt-core/default.nix
@@ -80,5 +80,6 @@ buildPythonPackage rec {
       jasonodoom
       jleightcap
     ];
+    teams = with lib.teams; [ ngi ];
   };
 }
