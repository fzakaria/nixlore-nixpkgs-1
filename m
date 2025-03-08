From: "Henrik Lievonen" <henrik.lievonen@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add henkkuli
Date: Sat, 08 Mar 2025 20:20:11 +0000
Message-ID: <388287.patch.bd2c59a49791@nixpkgs.nixlore.dev>
In-Reply-To: <388287@nixpkgs.nixlore.dev>
References: <388287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388287/commits/bd2c59a49791a97abe32325edfcfee1164ff7060
X-GitHub-Login: henkkuli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 50384d58d488..bcc7f51d8694 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -9396,6 +9396,12 @@
     matrix = "@chris:netsoj.nl";
     name = "Chris Josten";
   };
+  henkkuli = {
+    github = "henkkuli";
+    githubId = 5155857;
+    name = "Henrik Lievonen";
+    keys = [ { fingerprint = "7A71 5471 419A D31F 74F5  7483 E8EB 11CE 4135 CD6A"; } ];
+  };
   hennk = {
     email = "henning.kiel@gmail.com";
     github = "hennk";
