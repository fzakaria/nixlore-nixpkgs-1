From: "Herwig Hochleitner" <herwig@bendlas.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] nixos/state: wording
Date: Tue, 14 Nov 2023 05:13:36 +0000
Message-ID: <267365.patch.76b146fb53fd@nixpkgs.nixlore.dev>
In-Reply-To: <267365@nixpkgs.nixlore.dev>
References: <267365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267365/commits/76b146fb53fd1d59f879cf2f4b95e3e0d71b2113
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/state/requirements.md | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/state/requirements.md b/nixos/state/requirements.md
index 1a52888fa626..67af19b2200d 100644
--- a/nixos/state/requirements.md
+++ b/nixos/state/requirements.md
@@ -9,20 +9,20 @@
 There are various cases for the deployment descriptor to talk about
 the state of one of its instances at a given point in time:
 
-### Instance needs to move along with environment updates
+### Instance wants to move along with environment updates
 e.g.
 - Schema update for new database version
 - Restore state from backup location
 - Apply novelty in dependency order
 - Generate secrets for new services
 
-### Update process needs to include a check whether new version will apply to current state
+### Update process wants to predict how new version will apply to current state
 e.g.
 - database folder version <= database service version
 - username <-> uid assignment in new version matches /etc/passwd
 - running kernel supports required features (in case of switch)
 
-### Update process needs to offer resolution steps for errors and warnings
+### Update process wants to offer resolution steps in case of errors and warnings
 e.g.
 - data format from compatibility check
 - with executable resolution steps
