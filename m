From: "Lorenzo Manacorda" <lorenzo@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] team-list: join jitsi team
Date: Thu, 11 Apr 2024 13:03:19 +0000
Message-ID: <303351.patch.d40167f9a521@nixpkgs.nixlore.dev>
In-Reply-To: <303351@nixpkgs.nixlore.dev>
References: <303351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303351/commits/d40167f9a52192e4e698bd9ee04d6c5bd335e2df
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/team-list.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index 5e87d28992dc..5a627d45c4ab 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -484,6 +484,7 @@ with lib.maintainers; {
       ryantm
       lassulus
       yayayayaka
+      asymmetric
     ];
     scope = "Maintain Jitsi.";
     shortName = "Jitsi";
