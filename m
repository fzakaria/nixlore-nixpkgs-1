From: "jkachmar" <j@mercury.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] maintainer-list: add jkachmar
Date: Wed, 07 May 2025 17:31:17 +0000
Message-ID: <404991.patch.6446684ac20d@nixpkgs.nixlore.dev>
In-Reply-To: <404991@nixpkgs.nixlore.dev>
References: <404991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404991/commits/6446684ac20dcf1ad30c8a03d0eb63a349081699
X-GitHub-Login: jkachmar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 6 ++++++
 maintainers/team-list.nix       | 1 +
 2 files changed, 7 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 05da2a8b7b3d..eb3eb246e773 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -11576,6 +11576,12 @@
     githubId = 9866621;
     name = "Jack";
   };
+  jkachmar = {
+    email = "git@jkachmar.com";
+    github = "jkachmar";
+    githubId = 8461423;
+    name = "jkachmar";
+  };
   jkarlson = {
     email = "jekarlson@gmail.com";
     github = "ethorsoe";
diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index 7ccce16b410d..85ffc27ca193 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -843,6 +843,7 @@ with lib.maintainers;
       Gabriella439
       curran
       lf-
+      jkachmar
     ];
     scope = "Group registry for packages maintained by Mercury";
     shortName = "Mercury Employees";
