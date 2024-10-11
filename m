From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] maintainers/team-list: add AndersonTorres and linj to emacs team
Date: Fri, 11 Oct 2024 19:20:22 +0000
Message-ID: <347973.patch.2a534e8ac20f@nixpkgs.nixlore.dev>
In-Reply-To: <347973@nixpkgs.nixlore.dev>
References: <347973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347973/commits/2a534e8ac20f93121b5d45798b2680a37dbee383
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/team-list.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index 546c944e0c53..ed58cddae166 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -278,7 +278,11 @@ with lib.maintainers;
   };
 
   emacs = {
-    members = [ adisbladis ];
+    members = [
+      AndersonTorres
+      adisbladis
+      linj
+    ];
     scope = "Maintain the Emacs editor and packages.";
     shortName = "Emacs";
   };
