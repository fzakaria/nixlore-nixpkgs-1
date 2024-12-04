From: "Rayne" <rayne+git@digitalrayne.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Remove rane as maintainer
Date: Wed, 04 Dec 2024 15:15:08 +0000
Message-ID: <361787.patch.f6b162d99477@nixpkgs.nixlore.dev>
In-Reply-To: <361787@nixpkgs.nixlore.dev>
References: <361787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361787/commits/f6b162d9947740fdab587df755eacf0808ba0f80
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f3ce448f60f2116ac3316648a956463565da222b)
---
 maintainers/maintainer-list.nix | 6 ------
 maintainers/team-list.nix       | 1 -
 2 files changed, 7 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 56ab9c55d4db..3a28757de6d6 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -18220,12 +18220,6 @@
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
