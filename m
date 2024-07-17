From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] teams: populate swift.members
Date: Wed, 17 Jul 2024 16:16:38 +0000
Message-ID: <327960.patch.6f094d16cbf4@nixpkgs.nixlore.dev>
In-Reply-To: <327960@nixpkgs.nixlore.dev>
References: <327960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327960/commits/6f094d16cbf448820bd6ac52a62b11d752b45e55
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/team-list.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index a645038be7b1..5497412aa2b6 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -952,7 +952,12 @@ with lib.maintainers;
   };
 
   swift = {
-    members = [ ];
+    members = [
+      dduan
+      stephank
+      trepetti
+      trundle
+    ];
     scope = "Maintain Swift compiler suite for NixOS.";
     shortName = "Swift";
   };
