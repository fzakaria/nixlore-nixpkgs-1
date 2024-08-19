From: "Brian Lee" <blee@satstack.cloud>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] add maintainer: bleetube
Date: Mon, 19 Aug 2024 02:44:49 +0000
Message-ID: <335722.patch.952a596ab833@nixpkgs.nixlore.dev>
In-Reply-To: <335722@nixpkgs.nixlore.dev>
References: <335722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335722/commits/952a596ab833312231c5ff3b88c424ed85efe31b
X-GitHub-Login: bleetube
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index d4acdd127c67..994a41cf13cc 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -2702,6 +2702,14 @@
     githubId = 5700358;
     name = "Thomas Blank";
   };
+  bleetube = {
+    email = "git@blee.tube";
+    matrix = "@blee:satstack.cloud";
+    name = "Brian Lee";
+    github = "bleetube";
+    githubId = 77934086;
+    keys = [ { fingerprint = "4CA3 48F6 8FE1 1777 8EDA 3860 B9A2 C1B0 25EC 2C55"; } ];
+  };
   blinry = {
     name = "blinry";
     email = "mail@blinry.org";
