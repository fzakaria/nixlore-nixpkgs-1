From: "Wroclaw" <wroclaw223@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: add github attribute to amozeo
Date: Sat, 30 Nov 2024 14:15:48 +0000
Message-ID: <360436.patch.39b2b3b5a679@nixpkgs.nixlore.dev>
In-Reply-To: <360436@nixpkgs.nixlore.dev>
References: <360436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360436/commits/39b2b3b5a679140291c4a79f9489a69debae3098
X-GitHub-Login: amozeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

tooling around nixpkgs doesn't use githubId attribute
---
 maintainers/maintainer-list.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 51e282bfce87..ee680a4fecfc 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -1309,6 +1309,7 @@
   };
   amozeo = {
     email = "wroclaw223@outlook.com";
+    github = "amozeo";
     githubId = 37040543;
     name = "Wroclaw";
   };
