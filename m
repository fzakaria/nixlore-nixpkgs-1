From: "ojii3" <84656786+OJII3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Revert "kdeconnect-macos: init at master-5196-macos"
Date: Mon, 14 Jul 2025 10:23:48 +0000
Message-ID: <425048.patch.160e618c6e9e@nixpkgs.nixlore.dev>
In-Reply-To: <425048@nixpkgs.nixlore.dev>
References: <425048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425048/commits/160e618c6e9e8b82c99093cc7784ba42e9fb17a9
X-GitHub-Login: OJII3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit e8bcdcdb415329560008b186b057b6acc260de8d.
---
 maintainers/maintainer-list.nix | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 1a0d840897d9..67a635615292 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -18710,12 +18710,6 @@
     githubId = 31112680;
     name = "oidro";
   };
-  ojii3 = {
-    name = "OJII3";
-    email = "ojii3.dev@gmail.com";
-    github = "OJII3";
-    githubId = 84656786;
-  };
   ok-nick = {
     email = "nick.libraries@gmail.com";
     github = "ok-nick";
