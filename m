From: "dettlaff" <dettlaff@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] maintainers: fix syntax
Date: Sun, 19 Nov 2023 20:18:05 +0000
Message-ID: <268570.patch.e44d66963553@nixpkgs.nixlore.dev>
In-Reply-To: <268570@nixpkgs.nixlore.dev>
References: <268570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268570/commits/e44d66963553af13e2a5637bce9ef1a8470e5bc4
X-GitHub-Login: xdettlaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 9ad46c3c8dc7..e2744c4ce711 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -4385,12 +4385,12 @@
     githubId = 724433;
   };
   dettlaff = {
-  	name = "dettlaff":
+  	name = "dettlaff";
   	email = "dettlaff@riseup.net";
   	matrix = "@dettlaff:inex.rocks";
   	github = "xdettlaff";
   	githubId = 113319266;
-  }
+  };
   Dettorer = {
     name = "Paul Hervot";
     email = "paul.hervot@dettorer.net";
