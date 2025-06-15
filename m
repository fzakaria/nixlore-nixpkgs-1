From: "Yogansh Sharma" <yogansh@yogansh.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add yogansh
Date: Sun, 15 Jun 2025 11:51:12 +0000
Message-ID: <416943.patch.b70ec63e33fa@nixpkgs.nixlore.dev>
In-Reply-To: <416943@nixpkgs.nixlore.dev>
References: <416943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416943/commits/b70ec63e33fae9ad13895a8cd92e383a5438ff84
X-GitHub-Login: YoganshSharma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index c45018a4b839..d15b28e0f3ee 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -27530,6 +27530,15 @@
     githubId = 40352765;
     name = "Yoctocell";
   };
+  yogansh = {
+    email = "yogansh@yogansh.tech";
+    github = "YoganshSharma";
+    githubId = 38936915;
+    name = "Yogansh Sharma";
+    keys = [
+      { fingerprint = "D2A8 A906 ACA7 B6D6 575E 9A2F 3A49 5054 6EA6 9E5C"; }
+    ];
+  };
   yomaq = {
     name = "yomaq";
     github = "yomaq";
