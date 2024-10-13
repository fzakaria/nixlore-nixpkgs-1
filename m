From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] maintainers/team-list: add emily to the Darwin team
Date: Sun, 13 Oct 2024 02:22:49 +0000
Message-ID: <348183.patch.3cbf89bf29d4@nixpkgs.nixlore.dev>
In-Reply-To: <348183@nixpkgs.nixlore.dev>
References: <348183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348183/commits/3cbf89bf29d4cbcdf12d881f12f81f0ad0271e53
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/team-list.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index 95804a88dc27..485b15418b4d 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -195,6 +195,7 @@ with lib.maintainers;
 
   darwin = {
     members = [
+      emily
       reckenrode
       toonn
     ];
