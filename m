From: "C4 Patino" <c4patino@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] maintainers: add c4thebomb
Date: Thu, 12 Jun 2025 17:03:39 +0000
Message-ID: <416196.patch.27a5da7bdc60@nixpkgs.nixlore.dev>
In-Reply-To: <416196@nixpkgs.nixlore.dev>
References: <416196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416196/commits/27a5da7bdc60770de6d2342aaa5ea1dd0d94c0c4
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 3e21a686e76f8c984cf2230a04823a42f3c22ee1)
---
 maintainers/maintainer-list.nix                       | 11 +++++++++++
 .../networking/remote/teamviewer/default.nix          |  1 +
 2 files changed, 12 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 486d4c52d77d..13259a602110 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -3416,6 +3416,17 @@
     githubId = 382011;
     name = "c4605";
   };
+  c4thebomb = {
+    name = "Ceferino Patino";
+    email = "c4patino@gmail.com";
+    github = "c4thebomb";
+    githubId = 79673111;
+    keys = [
+      {
+        fingerprint = "EA60 D516 A926 7532 369D  3E67 E161 DF22 9EC1 280E";
+      }
+    ];
+  };
   caarlos0 = {
     name = "Carlos A Becker";
     email = "carlos@becker.software";
diff --git a/pkgs/applications/networking/remote/teamviewer/default.nix b/pkgs/applications/networking/remote/teamviewer/default.nix
index 45c972d4f87e..f9cdcd804b34 100644
--- a/pkgs/applications/networking/remote/teamviewer/default.nix
+++ b/pkgs/applications/networking/remote/teamviewer/default.nix
@@ -162,6 +162,7 @@ mkDerivation rec {
       jagajaga
       jraygauthier
       gador
+      c4thebomb
     ];
   };
 }
