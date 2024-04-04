From: "Lorenzo Manacorda" <lorenzo@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] team-list: leave docs team
Date: Thu, 04 Apr 2024 18:35:34 +0000
Message-ID: <301612.patch.7e0cd2f26330@nixpkgs.nixlore.dev>
In-Reply-To: <301612@nixpkgs.nixlore.dev>
References: <301612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301612/commits/7e0cd2f26330d8b8b41cd875e474ca39d0f43f01
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/team-list.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index 60c5c7dadf55..9380e1e2aa21 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -257,7 +257,6 @@ with lib.maintainers; {
 
   docs = {
     members = [
-      asymmetric
       ryantm
     ];
     scope = "Maintain nixpkgs/NixOS documentation and tools for building it.";
