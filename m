From: "Dee Engan" <writing@deeengan.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: add deeengan
Date: Fri, 08 Nov 2024 09:37:56 +0000
Message-ID: <354438.patch.a51bd410393a@nixpkgs.nixlore.dev>
In-Reply-To: <354438@nixpkgs.nixlore.dev>
References: <354438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354438/commits/a51bd410393ad4c3b1492abcb915be25ae2414eb
X-GitHub-Login: deeengan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index f419fa734a09..84bd30dab2ec 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -5134,6 +5134,12 @@
     github = "DeclanRixon";
     githubId = 57464835;
   };
+  deeengan = {
+    github = "deeengan";
+    githubId = 87693324;
+    name = "Dee Engan";
+    keys = [ { fingerprint = "9C24 79F5 F0CE 48F4 00EE  4A5B B8ED 46EB 468B F72D"; } ];
+  };
   deejayem = {
     email = "nixpkgs.bu5hq@simplelogin.com";
     github = "deejayem";
