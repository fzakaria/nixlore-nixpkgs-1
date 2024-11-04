From: "pavankumar" <katakampavan.btech@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] added me as a maintainer
Date: Mon, 04 Nov 2024 11:59:55 +0000
Message-ID: <353633.patch.f913f70c3212@nixpkgs.nixlore.dev>
In-Reply-To: <353633@nixpkgs.nixlore.dev>
References: <353633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353633/commits/f913f70c32121184557617308e01dc5daa7caca2
X-GitHub-Login: knvpk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix                             | 6 ++++++
 pkgs/development/python-modules/harlequin-mysql/default.nix | 2 +-
 2 files changed, 7 insertions(+), 1 deletion(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index fed81e98a0ff..5288a18e3c70 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -11510,6 +11510,12 @@
     githubId = 361496;
     name = "Nikola Knežević";
   };
+  knvpk = {
+    email = "katakampavan.btech@gmail.com";
+    github = "knvpk";
+    githubId = 6078669;
+    name = "Pavan Katakam";
+  };
   kolaente = {
     email = "k@knt.li";
     github = "kolaente";
diff --git a/pkgs/development/python-modules/harlequin-mysql/default.nix b/pkgs/development/python-modules/harlequin-mysql/default.nix
index 241015118593..450afc71d46d 100644
--- a/pkgs/development/python-modules/harlequin-mysql/default.nix
+++ b/pkgs/development/python-modules/harlequin-mysql/default.nix
@@ -40,6 +40,6 @@ buildPythonPackage rec {
     description = "A Harlequin adapter for MySQL";
     homepage = "https://pypi.org/project/harlequin-mysql/";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ pcboy ];
+    maintainers = with lib.maintainers; [ knvpk ];
   };
 }
