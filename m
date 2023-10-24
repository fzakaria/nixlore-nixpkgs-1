From: "Tobias Stenzel" <ts@flyingcircus.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 061/100] maintainers/teams: flyingcircus ctheune -> theuni
Date: Tue, 24 Oct 2023 14:56:04 +0000
Message-ID: <263156.patch.041b1c9ba785@nixpkgs.nixlore.dev>
In-Reply-To: <263156@nixpkgs.nixlore.dev>
References: <263156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263156/commits/041b1c9ba785d1324027060b6f6088b2a130a430
X-GitHub-Login: thillux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes a mistake in the original commit a7e0b90535dbe55c5f32cf4fe5a18e6899509a44.
`ctheune` is actually `theuni` in the maintainers list.
---
 maintainers/team-list.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index 308da03cd9e1..b2ab74d468fa 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -275,7 +275,7 @@ with lib.maintainers; {
   flyingcircus = {
     # Verify additions by approval of an already existing member of the team.
     members = [
-      ctheune
+      theuni
       dpausp
       leona
     ];
