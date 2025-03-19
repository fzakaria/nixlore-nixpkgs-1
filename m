From: "Luna Nova" <git@lunnova.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] maintainers/team-list: add GZGavinZhao & LunNova to rocm team, remove Madouura
Date: Wed, 19 Mar 2025 01:31:57 +0000
Message-ID: <391142.patch.62be2042b93e@nixpkgs.nixlore.dev>
In-Reply-To: <391142@nixpkgs.nixlore.dev>
References: <391142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391142/commits/62be2042b93e7eefbe56263dd3d5567884c60b6e
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/issues/385288
---
 maintainers/team-list.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index 060b633c5d59..09528063e791 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -1017,8 +1017,9 @@ with lib.maintainers;
 
   rocm = {
     members = [
-      Madouura
       Flakebi
+      GZGavinZhao
+      LunNova
       mschwaig
     ];
     githubTeams = [ "rocm-maintainers" ];
