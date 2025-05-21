From: "Nicodemus Paradiso" <nicodemus26@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] Fix duplicate maintainer
Date: Wed, 21 May 2025 21:58:36 +0000
Message-ID: <409562.patch.a81bc79c54d3@nixpkgs.nixlore.dev>
In-Reply-To: <409562@nixpkgs.nixlore.dev>
References: <409562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409562/commits/a81bc79c54d3dbc7f7ee8f09eeff2bb4b6c3115b
X-GitHub-Login: nicodemus26
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 10 ++--------
 1 file changed, 2 insertions(+), 8 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 2a690644ffe9..c1be69db4e03 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -17540,10 +17540,11 @@
     name = "Nicolò Balzarotti";
   };
   nicodemus26 = {
-    email = "nicodemus26@gmail.com";
+    email = "hi@nicodemus.dev";
     github = "nicodemus26";
     githubId = 58434;
     name = "Nicodemus Paradiso";
+    keys = [ { fingerprint = "5F59 D92C 686F 3812 5510 1040 285E 8D1B D1B5 FC10" ; } ];
   };
   nicolas-goudry = {
     email = "goudry.nicolas@gmail.com";
@@ -17565,13 +17566,6 @@
     name = "nicoo";
     keys = [ { fingerprint = "E44E 9EA5 4B8E 256A FB73 49D3 EC9D 3708 72BC 7A8C"; } ];
   };
-  nicodemus26 = {
-    email = "hi@nicodemus.dev";
-    github = "nicodemus26";
-    githubId = 58434;
-    name = "Nicodemus Paradiso";
-    keys = [ { fingerprint = "5F59 D92C 686F 3812 5510 1040 285E 8D1B D1B5 FC10" ; } ];
-  };
   nidabdella = {
     name = "Mohamed Nidabdella";
     email = "nidabdella.mohamed@gmail.com";
