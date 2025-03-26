From: "Thilo Billerbeck" <thilo.billerbeck@officerent.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers/team: update marketing team members and github team
Date: Wed, 26 Mar 2025 15:07:25 +0000
Message-ID: <393408.patch.538360f6e3eb@nixpkgs.nixlore.dev>
In-Reply-To: <393408@nixpkgs.nixlore.dev>
References: <393408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393408/commits/538360f6e3ebc4f0d30e83d4b345d16679bc7a0e
X-GitHub-Login: thilobillerbeck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/team-list.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index 587d63898ea3..21acbba8ef37 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -761,10 +761,15 @@ with lib.maintainers;
 
   marketing = {
     members = [
+      idabzo
+      thilobillerbeck
+      flyfloh
+      djacu
       tomberek
     ];
     scope = "Marketing of Nix/NixOS/nixpkgs.";
     shortName = "Marketing";
+    githubTeams = [ "marketing-team" ];
     enableFeatureFreezePing = true;
   };
 
