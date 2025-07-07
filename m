From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] kikit: add ngi team
Date: Mon, 07 Jul 2025 08:16:48 +0000
Message-ID: <423141.patch.014e169873b8@nixpkgs.nixlore.dev>
In-Reply-To: <423141@nixpkgs.nixlore.dev>
References: <423141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423141/commits/014e169873b8a9700c16a593a20e015c2aa54b11
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ki/kikit/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ki/kikit/default.nix b/pkgs/by-name/ki/kikit/default.nix
index ec14a101e9df..86a51a1cac54 100644
--- a/pkgs/by-name/ki/kikit/default.nix
+++ b/pkgs/by-name/ki/kikit/default.nix
@@ -106,6 +106,7 @@ buildPythonApplication rec {
       jfly
       matusf
     ];
+    teams = with lib.teams; [ ngi ];
     license = lib.licenses.mit;
   };
 }
