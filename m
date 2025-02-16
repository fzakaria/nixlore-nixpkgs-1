From: "bubblepipe" <bubblepipe42@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] add maintainer
Date: Sun, 16 Feb 2025 10:51:59 +0000
Message-ID: <382537.patch.dd172ed2f355@nixpkgs.nixlore.dev>
In-Reply-To: <382537@nixpkgs.nixlore.dev>
References: <382537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382537/commits/dd172ed2f355f55a8496920870e1c77551818c31
X-GitHub-Login: bubblepipe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index a438077c23d9..f010d4d20320 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -3527,6 +3527,12 @@
     githubId = 32319131;
     name = "Brett L";
   };
+  bubblepipe = {
+    email = "bubblepipe42@gmail.com";
+    github = "bubblepipe";
+    githubId = 30717258;
+    name = "bubblepipe";
+  };
   buckley310 = {
     email = "sean.bck@gmail.com";
     matrix = "@buckley310:matrix.org";
