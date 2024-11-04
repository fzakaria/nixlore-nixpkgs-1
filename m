From: "ash" <ash@sorrel.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] CONTRIBUTING.md: Add note about nixpkgs-merge-bot restricted authors
Date: Mon, 04 Nov 2024 17:14:58 +0000
Message-ID: <353674.patch.5058251dd857@nixpkgs.nixlore.dev>
In-Reply-To: <353674@nixpkgs.nixlore.dev>
References: <353674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353674/commits/5058251dd857233ac0e7f191583d957400d87696
X-GitHub-Login: keysmashes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 CONTRIBUTING.md | 1 +
 1 file changed, 1 insertion(+)

diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
index b9599f4a2e66..f40d7df3b557 100644
--- a/CONTRIBUTING.md
+++ b/CONTRIBUTING.md
@@ -313,6 +313,7 @@ Container system, boot system and library changes are some examples of the pull
 
 To streamline automated updates, leverage the nixpkgs-merge-bot by simply commenting `@NixOS/nixpkgs-merge-bot merge`. The bot will verify if the following conditions are met, refusing to merge otherwise:
 
+- the PR author should be @r-ryantm;
 - the commenter that issued the command should be among the package maintainers;
 - the package should reside in `pkgs/by-name`.
 
