From: "Chris" <chris@echoz.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add Echoz
Date: Wed, 18 Dec 2024 17:47:48 +0000
Message-ID: <366237.patch.0aab3056a7df@nixpkgs.nixlore.dev>
In-Reply-To: <366237@nixpkgs.nixlore.dev>
References: <366237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366237/commits/0aab3056a7df6e4766f326c5343c75ad45e5a4e6
X-GitHub-Login: echozio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index ddecf2a644bd..7cdbedf1c6f9 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -6458,6 +6458,12 @@
     githubId = 7875;
     name = "Rommel Martinez";
   };
+  Echoz = {
+    name = "Echoz";
+    email = "nixpkgs@echoz.io";
+    github = "echozio";
+    githubId = 7262891;
+  };
   ecklf = {
     email = "ecklf@icloud.com";
     github = "ecklf";
