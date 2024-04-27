From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers/team-list: remove ryantm from docs team
Date: Sat, 27 Apr 2024 05:14:26 +0000
Message-ID: <307148.patch.de445a63602b@nixpkgs.nixlore.dev>
In-Reply-To: <307148@nixpkgs.nixlore.dev>
References: <307148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307148/commits/de445a63602b6420f9756ea67fa193bc66fb0fc7
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/team-list.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index 1f94dbe0cabe..3541f9fc93be 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -264,9 +264,7 @@ with lib.maintainers; {
   };
 
   docs = {
-    members = [
-      ryantm
-    ];
+    members = [ ];
     scope = "Maintain nixpkgs/NixOS documentation and tools for building it.";
     shortName = "Docs";
     enableFeatureFreezePing = true;
