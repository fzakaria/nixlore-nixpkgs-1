From: "Jennifer Graul" <jgraul@relaix.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sbomnix: set meta.mainProgram
Date: Tue, 25 Feb 2025 10:30:08 +0000
Message-ID: <384973.patch.856b3da4413a@nixpkgs.nixlore.dev>
In-Reply-To: <384973@nixpkgs.nixlore.dev>
References: <384973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384973/commits/856b3da4413a3cae55ab5d23c57ea562609d8fb1
X-GitHub-Login: NetaliDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/sbomnix/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/security/sbomnix/default.nix b/pkgs/tools/security/sbomnix/default.nix
index 11fe22a01e17..d55375519195 100644
--- a/pkgs/tools/security/sbomnix/default.nix
+++ b/pkgs/tools/security/sbomnix/default.nix
@@ -93,5 +93,6 @@ python.pkgs.buildPythonApplication rec {
       henrirosten
       jk
     ];
+    mainProgram = "sbomnix";
   };
 }
