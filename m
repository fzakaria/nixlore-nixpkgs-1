From: "Auguste \"laggron42\" Charpentier" <laggron42@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] maintainers: add laggron42
Date: Fri, 15 Mar 2024 15:31:43 +0000
Message-ID: <296176.patch.2ef537cbd002@nixpkgs.nixlore.dev>
In-Reply-To: <296176@nixpkgs.nixlore.dev>
References: <296176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296176/commits/2ef537cbd0023ad2606f1dc16a10a6c97108c881
X-GitHub-Login: laggron42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 23b0e5213116..cebe9595dbd6 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -12427,6 +12427,15 @@
     keys = [ { fingerprint = "0375 DD9A EDD1 68A3 ADA3  9EBA EE23 6AA0 141E FCA3"; } ];
     name = "Joseph LaFreniere";
   };
+  laggron42 = {
+    name = "Auguste Charpentier";
+    email = "laggron42@gmail.com";
+    github = "laggron42";
+    githubId = 23153234;
+    keys = [{
+      fingerprint = "550B 75F1 FFB8 CB5D 047F  52DA 03BE 32E5 2B95 C97F";
+    }];
+  };
   lagoja = {
     github = "Lagoja";
     githubId = 750845;
