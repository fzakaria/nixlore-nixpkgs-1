From: "hauskens" <hauskens-git@disp.lease>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add hausken
Date: Mon, 08 Jul 2024 20:33:12 +0000
Message-ID: <325641.patch.47f9fe2f8481@nixpkgs.nixlore.dev>
In-Reply-To: <325641@nixpkgs.nixlore.dev>
References: <325641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325641/commits/47f9fe2f8481b4cf8e50797c679cf4d0107ffa70
X-GitHub-Login: hauskens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index a7471bcf1934..dac7f15215d9 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -7867,6 +7867,13 @@
     githubId = 33969028;
     name = "Sebastian Hasler";
   };
+  hausken = {
+    name = "Hausken";
+    email = "hauskens-git@disp.lease>";
+    github = "hauskens";
+    githubId = 79340822;
+    keys = [ { fingerprint = "3582 5B85 66C8 4F36 45C7  EC42 809F 7938 9CB1 8650"; } ];
+  };
   havvy = {
     email = "ryan.havvy@gmail.com";
     github = "Havvy";
