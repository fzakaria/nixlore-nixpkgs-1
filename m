From: "Simon Hauser" <simon.hauser@helsinki-systems.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] maintainers: add helsinki-jo
Date: Mon, 04 Nov 2024 09:05:47 +0000
Message-ID: <353611.patch.84743aa2c311@nixpkgs.nixlore.dev>
In-Reply-To: <353611@nixpkgs.nixlore.dev>
References: <353611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353611/commits/84743aa2c311f43296dde18a45757f693ac4d8f4
X-GitHub-Login: Conni2461
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 6 ++++++
 maintainers/team-list.nix       | 1 +
 2 files changed, 7 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index a778d7c1f34b..72b6c5eff6db 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -8674,6 +8674,12 @@
     githubId = 186660;
     name = "Miao, ZhiCheng";
   };
+  helsinki-Jo = {
+    email = "joachim.ernst@helsinki-systems.de";
+    github = "helsinki-Jo";
+    githubId = 155722885;
+    name = "Joachim Ernst";
+  };
   henkery = {
     email = "jim@reupload.nl";
     github = "henkery";
diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index 3b041aab6d0c..55c083c26087 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -465,6 +465,7 @@ with lib.maintainers;
     members = [
       das_j
       conni2461
+      helsinki-Jo
     ];
     scope = "Group registration for packages maintained by Helsinki Systems";
     shortName = "Helsinki Systems employees";
