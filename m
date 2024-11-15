From: "Rayne" <rayne+git@digitalrayne.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Remove rane as maintainer
Date: Fri, 15 Nov 2024 05:08:04 +0000
Message-ID: <356074.patch.f3ce448f60f2@nixpkgs.nixlore.dev>
In-Reply-To: <356074@nixpkgs.nixlore.dev>
References: <356074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356074/commits/f3ce448f60f2116ac3316648a956463565da222b
X-GitHub-Login: digitalrane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 6 ------
 maintainers/team-list.nix       | 1 -
 2 files changed, 7 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index d975ebfc7ea5..5e2792825044 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -18180,12 +18180,6 @@
     githubId = 5653911;
     name = "Rampoina";
   };
-  rane = {
-    email = "rane+nix@junkyard.systems";
-    github = "digitalrane";
-    githubId = 1829286;
-    name = "Rane";
-  };
   ranfdev = {
     email = "ranfdev@gmail.com";
     name = "Lorenzo Miglietta";
diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index 3deec6c11555..613d6be6753a 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -1076,7 +1076,6 @@ with lib.maintainers;
     members = [
       hehongbo
       lach
-      rane
       sigmasquadron
     ];
     scope = "Maintain the Xen Project Hypervisor and the related tooling ecosystem.";
