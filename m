From: "Paul Meyer" <49727155+katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] maintainers: remove jonringer from all teams
Date: Tue, 25 Jun 2024 11:38:26 +0000
Message-ID: <322386.patch.6f73c1a2ba44@nixpkgs.nixlore.dev>
In-Reply-To: <322386@nixpkgs.nixlore.dev>
References: <322386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322386/commits/6f73c1a2ba445b6eac07514e4c64b6583d3da37b
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Paul Meyer <49727155+katexochen@users.noreply.github.com>
---
 maintainers/team-list.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index 51b5f575487a..4cb61377a0a4 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -460,7 +460,6 @@ with lib.maintainers;
     members = [
       cleverca22
       disassembler
-      jonringer
       manveru
       nrdxp
     ];
@@ -794,7 +793,6 @@ with lib.maintainers;
   python = {
     members = [
       hexa
-      jonringer
       natsukium
     ];
     scope = "Maintain the Python interpreter and related packages.";
@@ -913,7 +911,6 @@ with lib.maintainers;
     members = [
       atemu
       eclairevoyant
-      jonringer
       k900
       mkg20001
     ];
@@ -945,7 +942,6 @@ with lib.maintainers;
   vim = {
     members = [
       figsoda
-      jonringer
       softinio
       teto
     ];
