From: "Fionn Kelleher" <fionn@daytona.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] maintainers: add osslate
Date: Thu, 18 Apr 2024 17:21:31 +0000
Message-ID: <305098.patch.a9b250db6010@nixpkgs.nixlore.dev>
In-Reply-To: <305098@nixpkgs.nixlore.dev>
References: <305098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305098/commits/a9b250db6010e52b96b1dc8a1fc5e6003e937fb6
X-GitHub-Login: oceileachair
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 62ca359b7982..d52ee4ec7878 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -15083,6 +15083,13 @@
     githubId = 104593071;
     name = "Oliver Schmidt";
   };
+  osslate = {
+    email = "fionn@kelleher.email";
+    github = "osslate";
+    githubId = 773673;
+    matrix = "@osslate:fsfe.org";
+    name = "Fionn Kelleher";
+  };
   ostrolucky = {
     email = "gabriel.ostrolucky@gmail.com";
     github = "ostrolucky";
