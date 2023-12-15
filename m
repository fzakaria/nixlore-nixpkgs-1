From: "Willow" <willow.ch@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add willow_ch
Date: Fri, 15 Dec 2023 22:24:37 +0000
Message-ID: <274558.patch.501faf79fac6@nixpkgs.nixlore.dev>
In-Reply-To: <274558@nixpkgs.nixlore.dev>
References: <274558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274558/commits/501faf79fac647947bcbca6d9b0ae55c232c70d8
X-GitHub-Login: allegedengineer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index d20aa7db61ad..fb9bcf8f0a3b 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -19719,6 +19719,15 @@
     githubId = 20464732;
     name = "Willi Butz";
   };
+  willow_ch = {
+    email = "nix@w.wolo.dev";
+    github = "spaghetus";
+    githubId = 28763739;
+    name = "Willow Carlson-Huber";
+    keys = [{
+      fingerprint = "FE21E0981CDFD50ADD086423C21A693BA4693A60";
+    }];
+  };
   willswats = {
     email = "williamstuwatson@gmail.com";
     github = "willswats";
