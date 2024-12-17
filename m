From: "Marvin Vogt" <m@rvinvogt.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add srv6d
Date: Tue, 17 Dec 2024 21:40:49 +0000
Message-ID: <366005.patch.db18211d0f59@nixpkgs.nixlore.dev>
In-Reply-To: <366005@nixpkgs.nixlore.dev>
References: <366005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366005/commits/db18211d0f59b8c93412ff8dac0e4a448acc69f4
X-GitHub-Login: marvinvogt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index b7fc737a9cd4..2459ceffd8d0 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -21250,6 +21250,12 @@
     github = "srounce";
     githubId = 60792;
   };
+  srv6d = {
+    name = "Marvin Vogt";
+    github = "SRv6d";
+    githubId = 18124752;
+    email = "m@rvinvogt.com";
+  };
   Srylax = {
     name = "Srylax";
     email = "srylax+nixpkgs@srylax.dev";
