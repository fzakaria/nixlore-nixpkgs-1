From: "Michael Glass" <me@mike.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] maintainers: add michaelglass
Date: Tue, 16 Jul 2024 13:08:43 +0000
Message-ID: <327647.patch.66e02d31305f@nixpkgs.nixlore.dev>
In-Reply-To: <327647@nixpkgs.nixlore.dev>
References: <327647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327647/commits/66e02d31305f26fdb7f1172a35734c861e052cc6
X-GitHub-Login: michaelglass
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index c58880d779b3..2eba3933d754 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -13130,6 +13130,13 @@
     github = "michaeldonovan";
     githubId = 14077230;
   };
+  michaelglass = {
+    email = "nixpkgs@mike.is";
+    name = "Michael Glass";
+    github = "michaelglass";
+    githubId = 60136;
+    keys = [ { fingerprint = "46AF 8625 D92A 219B 8E6D  B7F8 9CDD 3769 1649 1385"; } ];
+  };
   michaelgrahamevans = {
     email = "michaelgrahamevans@gmail.com";
     name = "Michael Evans";
