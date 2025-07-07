From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] seppo: add ngi team
Date: Mon, 07 Jul 2025 10:05:46 +0000
Message-ID: <423163.patch.2addc1473d71@nixpkgs.nixlore.dev>
In-Reply-To: <423163@nixpkgs.nixlore.dev>
References: <423163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423163/commits/2addc1473d718cdb13dc0d7d4bd7dce9d9009dc1
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/seppo/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/se/seppo/package.nix b/pkgs/by-name/se/seppo/package.nix
index ed7253426908..260013a5b09e 100644
--- a/pkgs/by-name/se/seppo/package.nix
+++ b/pkgs/by-name/se/seppo/package.nix
@@ -69,6 +69,7 @@ ocamlPackages.buildDunePackage {
     description = "Personal Social Web";
     license = lib.licenses.gpl3Plus;
     maintainers = with lib.maintainers; [ infinidoge ];
+    teams = with lib.teams; [ ngi ];
     mainProgram = "seppo";
   };
 }
