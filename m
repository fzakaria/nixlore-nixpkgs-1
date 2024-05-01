From: =?utf-8?q?L=C3=A1szl=C3=B3_Kupcsik?= <koopac@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] maintainers: add b-rodrigues and kupac to R team
Date: Wed, 01 May 2024 21:15:42 +0000
Message-ID: <308367.patch.8a5c5280ef56@nixpkgs.nixlore.dev>
In-Reply-To: <308367@nixpkgs.nixlore.dev>
References: <308367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308367/commits/8a5c5280ef567c5c19865889f56d9be7d2084d38
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/team-list.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index ff096943d76b..b669ea888f39 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -855,8 +855,10 @@ with lib.maintainers; {
 
   r = {
     members = [
+      b-rodrigues
       bcdarwin
       jbedo
+      kupac
     ];
     scope = "Maintain the R programming language and related packages.";
     shortName = "R";
