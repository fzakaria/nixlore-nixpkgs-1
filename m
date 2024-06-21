From: "Samuel Dionne-Riel" <samuel@dionne-riel.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/21] maintainers: Drop "mobile" team
Date: Fri, 21 Jun 2024 05:55:32 +0000
Message-ID: <321436.patch.52b2c5e07efb@nixpkgs.nixlore.dev>
In-Reply-To: <321436@nixpkgs.nixlore.dev>
References: <321436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321436/commits/52b2c5e07efb1a069b72266b8457e77c988bcd0a
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/team-list.nix | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index 26ed7fd6ef51..51b5f575487a 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -677,12 +677,6 @@ with lib.maintainers;
     shortName = "Mercury Employees";
   };
 
-  mobile = {
-    members = [ samueldr ];
-    scope = "Maintain Mobile NixOS.";
-    shortName = "Mobile";
-  };
-
   nix = {
     members = [
       eelco
