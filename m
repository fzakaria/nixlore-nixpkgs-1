From: "Marcus Ramberg" <marcus@means.no>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers/team-list: update to match perl code owners
Date: Mon, 26 Aug 2024 11:53:23 +0000
Message-ID: <337453.patch.9a121e8fd832@nixpkgs.nixlore.dev>
In-Reply-To: <337453@nixpkgs.nixlore.dev>
References: <337453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337453/commits/9a121e8fd8329397cc96479d6e37b2489fb008b7
X-GitHub-Login: marcusramberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/team-list.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index 7ed03296204c..dc0d104ffce2 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -780,7 +780,11 @@ with lib.maintainers;
   };
 
   perl = {
-    members = [ sgo ];
+    members = [
+      sgo
+      marcusramberg
+      zakame
+    ];
     scope = "Maintain the Perl interpreter and Perl packages.";
     shortName = "Perl";
     enableFeatureFreezePing = true;
