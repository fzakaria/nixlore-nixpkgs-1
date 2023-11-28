From: "aoife cassidy" <aoife@enby.space>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: sfr -> nbsp
Date: Tue, 28 Nov 2023 21:31:08 +0000
Message-ID: <270735.patch.2a3d97bcb083@nixpkgs.nixlore.dev>
In-Reply-To: <270735@nixpkgs.nixlore.dev>
References: <270735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270735/commits/2a3d97bcb08324c14a06c0861e05673a16690015
X-GitHub-Login: nbsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix         | 14 +++++++-------
 pkgs/applications/audio/mus/default.nix |  2 +-
 2 files changed, 8 insertions(+), 8 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 141a79b38442..56685b5e3ba5 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -12740,6 +12740,13 @@
     githubId = 1386642;
     name = "Noah Brenowitz";
   };
+  nbsp = {
+    email = "aoife@enby.space";
+    matrix = "@nbsp:enby.space";
+    github = "enbyspace";
+    githubId = 57151943;
+    name = "aoife cassidy";
+  };
   ncfavier = {
     email = "n@monade.li";
     matrix = "@ncfavier:matrix.org";
@@ -16354,13 +16361,6 @@
       fingerprint = "7246 B6E1 ABB9 9A48 4395  FD11 DC26 B921 A9E9 DBDE";
     }];
   };
-  sfr = {
-    email = "sol@solfisher.com";
-    matrix = "@sfr:enby.space";
-    github = "solfisher";
-    githubId = 57151943;
-    name = "Sol Fisher Romanoff";
-  };
   sfrijters = {
     email = "sfrijters@gmail.com";
     github = "SFrijters";
diff --git a/pkgs/applications/audio/mus/default.nix b/pkgs/applications/audio/mus/default.nix
index 1235486ab554..bfd92760a1c3 100644
--- a/pkgs/applications/audio/mus/default.nix
+++ b/pkgs/applications/audio/mus/default.nix
@@ -17,7 +17,7 @@ rustPlatform.buildRustPackage rec {
     description = "a pretty good mpd client";
     homepage = "https://sr.ht/~sfr/mus";
     license = licenses.mit;
-    maintainers = with maintainers; [ sfr ];
+    maintainers = with maintainers; [ nbsp ];
     mainProgram = "mus";
   };
 }
