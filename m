From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers/teams: update python team members
Date: Fri, 14 Jun 2024 18:31:00 +0000
Message-ID: <319872.patch.9f6d0973e15e@nixpkgs.nixlore.dev>
In-Reply-To: <319872@nixpkgs.nixlore.dev>
References: <319872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319872/commits/9f6d0973e15e25a3409041a2702996ca63097eb5
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated based on activity and perceived responsiveness.
---
 maintainers/team-list.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index 2bc124d6066a..a1ed29525bed 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -858,7 +858,7 @@ with lib.maintainers; {
     members = [
       hexa
       jonringer
-      tjni
+      natsukium
     ];
     scope = "Maintain the Python interpreter and related packages.";
     shortName = "Python";
