From: "samuel" <samworlds1231337@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] maintainer init
Date: Mon, 16 Dec 2024 01:07:24 +0000
Message-ID: <365475.patch.476ccbb1ae18@nixpkgs.nixlore.dev>
In-Reply-To: <365475@nixpkgs.nixlore.dev>
References: <365475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365475/commits/476ccbb1ae18f7a028a9e76af3e196cde306bd9a
X-GitHub-Login: SamuelH98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 23b0e5213116..09b2872fe5c3 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -20921,6 +20921,12 @@
     githubId = 216167;
     name = "Steve Jones";
   };
+  sjhaleprogrammer = {
+    email = "samworlds1231337@gmail.com";
+    github = "sjhaleprogrammer";
+    githubId = 60676867;
+    name = "Samuel Hale";
+  };
   sjmackenzie = {
     email = "setori88@gmail.com";
     github = "sjmackenzie";
