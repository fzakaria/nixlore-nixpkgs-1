From: "zach" <zach@dylibso.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add shipko
Date: Fri, 29 Dec 2023 20:36:58 +0000
Message-ID: <277606.patch.b8f0396bb10c@nixpkgs.nixlore.dev>
In-Reply-To: <277606@nixpkgs.nixlore.dev>
References: <277606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277606/commits/b8f0396bb10c71bba9e03fe8e413073216819270
X-GitHub-Login: zshipko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index d274e79238f1..01a4b156b33b 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -20715,6 +20715,12 @@
     githubId = 8100652;
     name = "David Mell";
   };
+  zshipko = {
+    email = "zachshipko@gmail.com";
+    github = "zshipko";
+    githubId = 332534;
+    name = "Zach Shipko";
+  };
   ztzg = {
     email = "dd@crosstwine.com";
     github = "ztzg";
