From: "Kamila Borowska" <kamila@borowska.pw>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: remove xfix matrix handle
Date: Wed, 17 Jan 2024 08:18:43 +0000
Message-ID: <281485.patch.dc2e527441ec@nixpkgs.nixlore.dev>
In-Reply-To: <281485@nixpkgs.nixlore.dev>
References: <281485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281485/commits/dc2e527441ec3452e4a0bd32585b42d37f1cca96
X-GitHub-Login: sugar700
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 92202c369f29..b7a782966ad3 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -20301,7 +20301,6 @@
   };
   xfix = {
     email = "kamila@borowska.pw";
-    matrix = "@xfix:matrix.org";
     github = "KamilaBorowska";
     githubId = 1297598;
     name = "Kamila Borowska";
