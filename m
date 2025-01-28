From: "John Titor" <50095635+JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] team-list: add johnrtitor to android team
Date: Tue, 28 Jan 2025 14:38:42 +0000
Message-ID: <377571.patch.3b7f0311a573@nixpkgs.nixlore.dev>
In-Reply-To: <377571@nixpkgs.nixlore.dev>
References: <377571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377571/commits/3b7f0311a5732aed4a17d939c52008820e849547
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/team-list.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index 4778365d5c9a..63cf97fd23b0 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -46,10 +46,11 @@ with lib.maintainers;
 
   android = {
     members = [
-      numinit
+      adrian-gierakowski
       hadilq
+      johnrtitor
+      numinit
       RossComputerGuy
-      adrian-gierakowski
     ];
     scope = "Maintain Android-related tooling in nixpkgs.";
     githubTeams = [ "android" ];
