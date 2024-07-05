From: "Paul Meyer" <49727155+katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] maintainers: remove jonringer from all teams
Date: Fri, 05 Jul 2024 19:53:27 +0000
Message-ID: <324886.patch.1069b59b068e@nixpkgs.nixlore.dev>
In-Reply-To: <324886@nixpkgs.nixlore.dev>
References: <324886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324886/commits/1069b59b068e5c0b3644f9ab929673333f564b35
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Paul Meyer <49727155+katexochen@users.noreply.github.com>
(cherry picked from commit 6f73c1a2ba445b6eac07514e4c64b6583d3da37b)
---
 maintainers/team-list.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index 88ec152d016c..376e252f7b4e 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -485,7 +485,6 @@ with lib.maintainers; {
     members = [
       cleverca22
       disassembler
-      jonringer
       manveru
       nrdxp
     ];
@@ -859,7 +858,6 @@ with lib.maintainers; {
   python = {
     members = [
       hexa
-      jonringer
       tjni
     ];
     scope = "Maintain the Python interpreter and related packages.";
@@ -983,7 +981,6 @@ with lib.maintainers; {
     members = [
       atemu
       eclairevoyant
-      jonringer
       k900
       mkg20001
     ];
@@ -1021,7 +1018,6 @@ with lib.maintainers; {
   vim = {
     members = [
       figsoda
-      jonringer
       softinio
       teto
     ];
