From: "Edwin Hermans" <edwin@madtech.cx>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] maintainers: add madeddie
Date: Mon, 28 Apr 2025 20:14:28 +0000
Message-ID: <402615.patch.aea568be5738@nixpkgs.nixlore.dev>
In-Reply-To: <402615@nixpkgs.nixlore.dev>
References: <402615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402615/commits/aea568be5738d0e4eeaf60dceb4d614018a9c691
X-GitHub-Login: madeddie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 8fd206a4db13..587cc966f6b3 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -14601,6 +14601,12 @@
     githubId = 60079945;
     keys = [ { fingerprint = "7590 C9DD E19D 4497 9EE9  0B14 CE96 9670 FB4B 4A56"; } ];
   };
+  madeddie = {
+    email = "edwin@madtech.cx";
+    github = "madeddie";
+    githubId = 140660;
+    name = "Edwin Hermans";
+  };
   madjar = {
     email = "georges.dubus@compiletoi.net";
     github = "madjar";
