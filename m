From: "mdnlss" <rob73hall@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] add smolpatches to maintainers
Date: Sun, 20 Apr 2025 23:38:36 +0000
Message-ID: <400417.patch.eace5782776f@nixpkgs.nixlore.dev>
In-Reply-To: <400417@nixpkgs.nixlore.dev>
References: <400417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400417/commits/eace5782776f946838cbfae893c87c5a04c002d2
X-GitHub-Login: SmolPatches
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 4c310977e192..44b2729d7292 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -22681,6 +22681,12 @@
     github = "syvb";
     githubId = 10530973;
   };
+  smolpatches = {
+    name = "Robert Hall";
+    github = "SmolPatches";
+    githubId = 102612257;
+    matrix = "@smolp:matrix.org";
+  };
   smona = {
     name = "Mel Bourgeois";
     email = "mason.bourgeois@gmail.com";
