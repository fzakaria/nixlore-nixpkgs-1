From: =?utf-8?q?Anders_Christiansen_S=C3=B8rby?= <anders@sorby.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] teams/quantum: init
Date: Mon, 09 Jun 2025 16:35:41 +0000
Message-ID: <415364.patch.5e3c6067c09a@nixpkgs.nixlore.dev>
In-Reply-To: <415364@nixpkgs.nixlore.dev>
References: <415364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415364/commits/5e3c6067c09a11569e8f8b15be3a58b1e03f1a96
X-GitHub-Login: Anderssorby
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/team-list.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index 7b95a1030df9..65b84627f781 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -846,6 +846,14 @@ with lib.maintainers;
     enableFeatureFreezePing = true;
   };
 
+  quantum = {
+    members = [
+      anderscs
+    ];
+    scope = "Maintain quantum computing software like pennylane and related packages.";
+    shortName = "Quantum";
+  };
+
   r = {
     members = [
       b-rodrigues
