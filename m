From: "Herwig Hochleitner" <herwig@bendlas.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] nixos/state: mention secret generation as an example
Date: Tue, 14 Nov 2023 05:13:35 +0000
Message-ID: <267365.patch.d577f73523d5@nixpkgs.nixlore.dev>
In-Reply-To: <267365@nixpkgs.nixlore.dev>
References: <267365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267365/commits/d577f73523d5182862dc6f378de79268fffc024f
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/state/requirements.md | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/state/requirements.md b/nixos/state/requirements.md
index 97acfef91335..1a52888fa626 100644
--- a/nixos/state/requirements.md
+++ b/nixos/state/requirements.md
@@ -14,6 +14,7 @@ e.g.
 - Schema update for new database version
 - Restore state from backup location
 - Apply novelty in dependency order
+- Generate secrets for new services
 
 ### Update process needs to include a check whether new version will apply to current state
 e.g.
