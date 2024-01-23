From: "Adam Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/9] maintainers/team-list: init lxc team
Date: Tue, 23 Jan 2024 17:47:02 +0000
Message-ID: <283269.patch.71d2dade37a5@nixpkgs.nixlore.dev>
In-Reply-To: <283269@nixpkgs.nixlore.dev>
References: <283269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283269/commits/71d2dade37a53b5b290156761bf2b5a9ee218cb0
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/team-list.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index 3d7bc52d7ecd..6131083097b1 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -567,6 +567,18 @@ with lib.maintainers; {
     enableFeatureFreezePing = true;
   };
 
+  lxc = {
+    members = [
+      aanderse
+      adamcstephens
+      jnsgruk
+      megheaiulian
+      mkg20001
+    ];
+    scope = "All things linuxcontainers. LXC, Incus, LXD and related packages.";
+    shortName = "lxc";
+  };
+
   lxqt = {
     members = [
       romildo
