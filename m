From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers/team-list: add ngi team
Date: Thu, 26 Sep 2024 14:21:56 +0000
Message-ID: <344669.patch.cc0e679aafec@nixpkgs.nixlore.dev>
In-Reply-To: <344669@nixpkgs.nixlore.dev>
References: <344669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344669/commits/cc0e679aafec63a998010143d0c8b9c043f1e0f0
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/team-list.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index e75a2850f2dc..919edbd7d7b4 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -745,6 +745,16 @@ with lib.maintainers;
     enableFeatureFreezePing = true;
   };
 
+  ngi = {
+    members = [
+      eljamm
+      fricklerhandwerk
+      wegank
+    ];
+    scope = "Maintain NGI-supported software.";
+    shortName = "NGI";
+  };
+
   node = {
     members = [ winter ];
     scope = "Maintain Node.js runtimes and build tooling.";
