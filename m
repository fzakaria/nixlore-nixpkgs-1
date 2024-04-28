From: "Sebastian Johansson" <dusty@chcl.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] Remove self from maintainer list
Date: Sun, 28 Apr 2024 18:02:22 +0000
Message-ID: <307526.patch.c3049215730e@nixpkgs.nixlore.dev>
In-Reply-To: <307526@nixpkgs.nixlore.dev>
References: <307526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307526/commits/c3049215730ee25597cf502f4729b5155462eadd
X-GitHub-Login: ChlorideCull
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 103b15e37926..f6cd5a966c1c 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -3546,12 +3546,6 @@
     githubId = 1118859;
     name = "Scott Worley";
   };
-  ChlorideCull = {
-    email = "nixrelated@chcl.se";
-    github = "ChlorideCull";
-    githubId = 4977063;
-    name = "Sebastian Johansson";
-  };
   choochootrain = {
     email = "hurshal@imap.cc";
     github = "choochootrain";
