From: "Lorenzo Manacorda" <lorenzo@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers/team-list: remove asymmetric from jitsi
Date: Fri, 18 Oct 2024 11:19:18 +0000
Message-ID: <349515.patch.4d56f18a8243@nixpkgs.nixlore.dev>
In-Reply-To: <349515@nixpkgs.nixlore.dev>
References: <349515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349515/commits/4d56f18a82430e1bc51cb7f8dfa2ed61bdf0447a
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/team-list.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index 7526987be2d2..1821660a506d 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -499,7 +499,6 @@ with lib.maintainers;
       ryantm
       lassulus
       yayayayaka
-      asymmetric
     ];
     scope = "Maintain Jitsi.";
     shortName = "Jitsi";
