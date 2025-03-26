From: "Rane" <rane+git@junkyard.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: Add rane as a maintainer, and to the Xen team
Date: Wed, 26 Mar 2025 05:49:04 +0000
Message-ID: <393306.patch.009ec1d3141c@nixpkgs.nixlore.dev>
In-Reply-To: <393306@nixpkgs.nixlore.dev>
References: <393306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393306/commits/009ec1d3141c9ecf2c3ab3b951428890f2c40e6f
X-GitHub-Login: digitalrane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 8 ++++++++
 maintainers/team-list.nix       | 1 +
 2 files changed, 9 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index ded32a943da7..306766e7c998 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -19822,6 +19822,14 @@
     githubId = 5653911;
     name = "Rampoina";
   };
+  rane = {
+    name = "Rane";
+    email = "rane+git@junkyard.systems";
+    matrix = "@rane:junkyard.systems";
+    github = "digitalrane";
+    githubId = 1829286;
+    keys = [ { fingerprint = "EBB6 0EE1 488F D04C D922  C039 AE96 1AF5 9D40 10B5"; } ];
+  };
   ranfdev = {
     email = "ranfdev@gmail.com";
     name = "Lorenzo Miglietta";
diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index 61a40c13ac3b..a27ed96e443a 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -1162,6 +1162,7 @@ with lib.maintainers;
       hehongbo
       lach
       sigmasquadron
+      rane
     ];
     scope = "Maintain the Xen Project Hypervisor and the related tooling ecosystem.";
     shortName = "Xen Project Hypervisor";
