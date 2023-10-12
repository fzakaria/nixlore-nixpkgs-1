From: "Emily Trau" <emily@downunderctf.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers/teams: add alejandrosame to minimal-bootstrap team
Date: Thu, 12 Oct 2023 00:57:46 +0000
Message-ID: <260565.patch.4cac98b91746@nixpkgs.nixlore.dev>
In-Reply-To: <260565@nixpkgs.nixlore.dev>
References: <260565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260565/commits/4cac98b9174615c1ffe9245e28515c948b51a32f
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/team-list.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index 6b90ce30588b..8b5a4a55963c 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -611,6 +611,7 @@ with lib.maintainers; {
 
   minimal-bootstrap = {
     members = [
+      alejandrosame
       artturin
       emilytrau
       ericson2314
