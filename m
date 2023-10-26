From: "Sebastian Walz" <sivizius@sivizius.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add sivizius
Date: Thu, 26 Oct 2023 17:47:42 +0000
Message-ID: <263631.patch.173f07d7ebc0@nixpkgs.nixlore.dev>
In-Reply-To: <263631@nixpkgs.nixlore.dev>
References: <263631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263631/commits/173f07d7ebc09cddb26ab368fb45ca752c3e1305
X-GitHub-Login: sivizius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 3ed0af81fc6d..de19c707d274 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -17595,6 +17595,17 @@
     githubId = 74413170;
     name = "Johannes Klein";
   };
+  sivizius = {
+    name = "Sebastian Walz";
+    email = "nixpkgs@sivizius.eu";
+    matrix = "@sivizius:matrix.org";
+    github = "sivizius";
+    githubId = 1690450;
+    keys = [
+      { fingerprint = "6A6A 9F7C 47BA 4CBE DCD5  CB74 7BB4 21C6 84E8 21D8"; }
+      { fingerprint = "CC18 62DD 3726 0C5E F4DA  26C7 9CB0 27E3 30D3 1FB0"; }
+    ];
+  };
   sivteck = {
     email = "sivaram1992@gmail.com";
     github = "sivteck";
