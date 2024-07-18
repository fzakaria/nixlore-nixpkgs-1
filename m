From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/12] todoman: depends on pytz
Date: Thu, 18 Jul 2024 17:04:39 +0000
Message-ID: <328227.patch.504d32e69985@nixpkgs.nixlore.dev>
In-Reply-To: <328227@nixpkgs.nixlore.dev>
References: <328227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328227/commits/504d32e69985ee156c39276cd5730fbd77f4ebbf
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/office/todoman/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/office/todoman/default.nix b/pkgs/applications/office/todoman/default.nix
index eae9e424857f..f5f18b7b66b0 100644
--- a/pkgs/applications/office/todoman/default.nix
+++ b/pkgs/applications/office/todoman/default.nix
@@ -34,6 +34,7 @@ python3.pkgs.buildPythonApplication rec {
     parsedatetime
     python-dateutil
     pyxdg
+    pytz
     tabulate
     urwid
   ];
