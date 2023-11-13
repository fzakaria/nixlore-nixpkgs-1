From: "Ivan Mincik" <ivan.mincik@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers/team-list: update team configuration
Date: Mon, 13 Nov 2023 08:03:52 +0000
Message-ID: <267168.patch.53fd90673ee0@nixpkgs.nixlore.dev>
In-Reply-To: <267168@nixpkgs.nixlore.dev>
References: <267168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267168/commits/53fd90673ee028763965ab3c504626d9d9742fa1
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* enable githubTeams
* enable enableFeatureFreezePing
---
 maintainers/team-list.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index ea5f4a53e1d1..3ad43f2a34e4 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -324,12 +324,16 @@ with lib.maintainers; {
   geospatial = {
     members = [
       imincik
-      sikmir
       nh2
+      sikmir
       willcohen
     ];
+    githubTeams = [
+      "geospatial"
+    ];
     scope = "Maintain geospatial packages.";
     shortName = "Geospatial";
+    enableFeatureFreezePing = true;
   };
 
   gitlab = {
