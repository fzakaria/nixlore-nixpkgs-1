From: "backtail" <accounts@maxgenson.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] fix syntax error
Date: Wed, 02 Jul 2025 21:23:55 +0000
Message-ID: <421914.patch.a21331400d62@nixpkgs.nixlore.dev>
In-Reply-To: <421914@nixpkgs.nixlore.dev>
References: <421914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421914/commits/a21331400d625be96ccb88ff77f955b1b4b3dc73
X-GitHub-Login: backtail
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 62de4fdf25ab..207ced8351c3 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -8966,6 +8966,7 @@
     github = "gavinrogers";
     githubId = 2430469;
     name = "Gavin Rogers";
+  };
   gax = {
     email = "mail@maxgenson.de";
     github = "backtail";
