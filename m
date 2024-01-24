From: "Radik Islamov" <vizid1337@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add vizid
Date: Wed, 24 Jan 2024 20:07:48 +0000
Message-ID: <283590.patch.a64ad809ea6e@nixpkgs.nixlore.dev>
In-Reply-To: <283590@nixpkgs.nixlore.dev>
References: <283590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283590/commits/a64ad809ea6ed286e68df90cc7c79747b3815127
X-GitHub-Login: ViZiD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index b3f297a6920e..52007818967d 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -19772,6 +19772,15 @@
     githubId = 326263;
     name = "Danny Wilson";
   };
+  vizid = {
+    email = "vizid1337@gmail.com";
+    github = "ViZiD";
+    githubId = 7444430;
+    name = "Radik Islamov";
+    keys = [{
+      fingerprint = "4B70 4CAC 5D3A 7126 A6EF  48E1 D0B0 CBDA F7A9 02DC";
+    }];
+  };
   vklquevs = {
     email = "vklquevs@gmail.com";
     github = "vklquevs";
