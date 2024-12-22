From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers/teams: vim -> neovim
Date: Sun, 22 Dec 2024 21:39:32 +0000
Message-ID: <367471.patch.0800968c8006@nixpkgs.nixlore.dev>
In-Reply-To: <367471@nixpkgs.nixlore.dev>
References: <367471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367471/commits/0800968c8006d4e962b8d2ac09cb3a7ae0b61d95
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/team-list.nix | 17 +++++++----------
 1 file changed, 7 insertions(+), 10 deletions(-)

diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index 92699be51581..97f984849265 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -803,6 +803,13 @@ with lib.maintainers;
     enableFeatureFreezePing = true;
   };
 
+  neovim = {
+    members = [ ];
+    githubTeams = [ "neovim" ];
+    scope = "Maintain the vim and neovim text editors and related packages.";
+    shortName = "Vim/Neovim";
+  };
+
   ngi = {
     members = [
       eljamm
@@ -1089,16 +1096,6 @@ with lib.maintainers;
     shortName = "coqui-ai TTS";
   };
 
-  vim = {
-    members = [
-      figsoda
-      softinio
-      teto
-    ];
-    scope = "Maintain the vim and neovim text editors and related packages.";
-    shortName = "Vim/Neovim";
-  };
-
   wdz = {
     members = [
       n0emis
