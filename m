From: "Felix Leitz" <felix.leitz92@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] maintainers: Add lzszt
Date: Fri, 22 Mar 2024 22:15:36 +0000
Message-ID: <298188.patch.732b271f7819@nixpkgs.nixlore.dev>
In-Reply-To: <298188@nixpkgs.nixlore.dev>
References: <298188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298188/commits/732b271f7819faa802af4adc682ffa61d8621fa1
X-GitHub-Login: lzszt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 63cd64998b0a..d39844660901 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -11698,6 +11698,12 @@
     githubId = 39707188;
     name = "Lynn Dong";
   };
+  lzszt = {
+    email = "github@lzszt.info";
+    github = "lzszt";
+    githubId = 10728024;
+    name = "lzszt";
+  };
   m00wl = {
     name = "Moritz Lumme";
     email = "moritz.lumme@gmail.com";
