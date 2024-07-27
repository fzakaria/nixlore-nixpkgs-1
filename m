From: "Anthony ROUSSEL" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] teams.openstack: add anthonyroussel
Date: Sat, 27 Jul 2024 19:40:40 +0000
Message-ID: <330490.patch.57b52b3aede0@nixpkgs.nixlore.dev>
In-Reply-To: <330490@nixpkgs.nixlore.dev>
References: <330490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330490/commits/57b52b3aede091dd5b285e8d0f0396da5046832a
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/team-list.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index 5497412aa2b6..8ce7e4273feb 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -749,7 +749,10 @@ with lib.maintainers;
   };
 
   openstack = {
-    members = [ SuperSandro2000 ];
+    members = [
+      SuperSandro2000
+      anthonyroussel
+    ];
     scope = "Maintain the ecosystem around OpenStack";
     shortName = "OpenStack";
   };
