From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 046/100] maintainers: Qt team takeover
Date: Thu, 15 Feb 2024 15:12:19 +0000
Message-ID: <289073.patch.f6bb8a922fef@nixpkgs.nixlore.dev>
In-Reply-To: <289073@nixpkgs.nixlore.dev>
References: <289073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289073/commits/f6bb8a922fef75dd6a81af0cfe25daca6e3b9c4b
X-GitHub-Login: yellowhat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/team-list.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index 39c1ddcc33c4..d5c490c29921 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -821,12 +821,18 @@ with lib.maintainers; {
 
   qt-kde = {
     members = [
+      ilya-fedin
+      k900
+      LunNova
+      mjm
+      nickcao
+      SuperSandro2000
       ttuegel
     ];
     githubTeams = [
       "qt-kde"
     ];
-    scope = "Maintain the KDE desktop environment and Qt.";
+    scope = "Maintain the Qt framework, KDE application suite, Plasma desktop environment and related projects.";
     shortName = "Qt / KDE";
     enableFeatureFreezePing = true;
   };
