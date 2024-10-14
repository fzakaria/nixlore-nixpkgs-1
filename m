From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 012/100] todoman: depends on pytz
Date: Mon, 14 Oct 2024 13:59:41 +0000
Message-ID: <348537.patch.0d1329bc7d66@nixpkgs.nixlore.dev>
In-Reply-To: <348537@nixpkgs.nixlore.dev>
References: <348537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348537/commits/0d1329bc7d664b18e12ae572d9a0c703438815d4
X-GitHub-Login: yuanwang-wf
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
