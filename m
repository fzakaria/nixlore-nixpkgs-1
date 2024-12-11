From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers/team-list: establish the gnome circle team
Date: Wed, 11 Dec 2024 09:00:36 +0000
Message-ID: <364181.patch.b52f2aeaebe6@nixpkgs.nixlore.dev>
In-Reply-To: <364181@nixpkgs.nixlore.dev>
References: <364181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364181/commits/b52f2aeaebe66f2bbfb8ebceab748728daef10d4
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/team-list.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index 69ef2da68f01..1c7942b10142 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -452,6 +452,16 @@ with lib.maintainers;
     enableFeatureFreezePing = true;
   };
 
+  gnome-circle = {
+    members = [
+      aleksana
+      dawidd6
+      getchoo
+    ];
+    scope = "Maintain GNOME Circle applications.";
+    shortname = "GNOME Circle";
+  };
+
   graalvm-ce = {
     members = [
       bandresen
