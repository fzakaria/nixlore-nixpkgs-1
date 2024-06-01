From: "Rahul Rameshbabu" <rrameshbabu@nvidia.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] maintainers: add binary-eater
Date: Sat, 01 Jun 2024 22:20:38 +0000
Message-ID: <316526.patch.b6a158f7e438@nixpkgs.nixlore.dev>
In-Reply-To: <316526@nixpkgs.nixlore.dev>
References: <316526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316526/commits/b6a158f7e4385185c0f145db5f9ab0ccdc26f8c2
X-GitHub-Login: Binary-Eater
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add maintainer information for Rahul Rameshbabu.

Signed-off-by: Rahul Rameshbabu <sergeantsagara@protonmail.com>
---
 maintainers/maintainer-list.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 40ab1b6aabd1..990cfbe825cd 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -2733,6 +2733,13 @@
     githubId = 19915050;
     name = "binarycat";
   };
+  binary-eater = {
+    email = "sergeantsagara@protonmail.com";
+    github = "Binary-Eater";
+    githubId = 10691440;
+    name = "Rahul Rameshbabu";
+    keys = [ { fingerprint = "678A 8DF1 D9F2 B51B 7110  BE53 FF24 7B3E 5411 387B"; } ];
+  };
   binsky = {
     email = "timo@binsky.org";
     github = "binsky08";
