From: "Marcel Novotny" <marceln@xcroco.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers/team-list: add novmar to jitsi team
Date: Sat, 29 Mar 2025 21:35:12 +0000
Message-ID: <394436.patch.c965960d6079@nixpkgs.nixlore.dev>
In-Reply-To: <394436@nixpkgs.nixlore.dev>
References: <394436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394436/commits/c965960d60791d17c4269eeb365323d4ba04a566
X-GitHub-Login: novmar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 6 ++++++
 maintainers/team-list.nix       | 1 +
 2 files changed, 7 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index ca469f56f0e2..a970f7ac4387 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -17367,6 +17367,12 @@
     githubId = 7191115;
     name = "Nova Leary";
   };
+  novmar = {
+    email = "novotny@marnov.cz";
+    github = "novmar";
+    githubId = 26750149;
+    name = "Marcel Novotny";
+  };
   novoxd = {
     email = "radnovox@gmail.com";
     github = "novoxd";
diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index 842a5960503e..f47833ec5c62 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -597,6 +597,7 @@ with lib.maintainers;
   jitsi = {
     members = [
       cleeyv
+      novmar
       ryantm
       lassulus
       yayayayaka
