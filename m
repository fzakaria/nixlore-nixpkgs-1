From: "PerchunPak" <git@perchun.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers/teams: explicitly specify a list of members
Date: Fri, 28 Feb 2025 12:54:59 +0000
Message-ID: <385792.patch.47023a96abb1@nixpkgs.nixlore.dev>
In-Reply-To: <385792@nixpkgs.nixlore.dev>
References: <385792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385792/commits/47023a96abb1d54142986b24daa061070a1116da
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/team-list.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index f5e3514a10e5..0e010b356d59 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -831,7 +831,12 @@ with lib.maintainers;
   };
 
   neovim = {
-    members = [ ];
+    members = [
+      GaetanLepage
+      khaneliman
+      mrcjkb
+      perchun
+    ];
     githubTeams = [ "neovim" ];
     scope = "Maintain the vim and neovim text editors and related packages.";
     shortName = "Vim/Neovim";
