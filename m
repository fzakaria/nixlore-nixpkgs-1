From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib.teams.linux-kernel.members: add k900
Date: Mon, 23 Sep 2024 19:34:31 +0000
Message-ID: <344037.patch.99d0c977fa14@nixpkgs.nixlore.dev>
In-Reply-To: <344037@nixpkgs.nixlore.dev>
References: <344037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344037/commits/99d0c977fa14a095661f6e8c83ed393b3f7e7af1
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/team-list.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index 5081616f1395..e75a2850f2dc 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -565,6 +565,7 @@ with lib.maintainers;
   linux-kernel = {
     members = [
       TredwellGit
+      k900
       ma27
       nequissimus
       qyliss
