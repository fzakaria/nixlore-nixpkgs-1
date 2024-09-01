From: "ivann" <ivann@0xf.re>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add iv-nn
Date: Sun, 01 Sep 2024 16:06:37 +0000
Message-ID: <338842.patch.ad9d07f5de6e@nixpkgs.nixlore.dev>
In-Reply-To: <338842@nixpkgs.nixlore.dev>
References: <338842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338842/commits/ad9d07f5de6e8be928ce090f8a4bc6b9ed2dd83e
X-GitHub-Login: iv-nn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 93ecaaf3098f..3dd0dbde957c 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -9493,6 +9493,12 @@
     githubId = 1318743;
     name = "Ivar";
   };
+  iv-nn = {
+    name = "iv-nn";
+    github = "iv-nn";
+    githubId = 49885246;
+    keys = [ { fingerprint = "6358 EF87 86E0 EF2F 1628  103F BAB5 F165 1C71 C9C3"; } ];
+  };
   ivyfanchiang = {
     email = "dev@ivyfanchiang.ca";
     github = "hexadecimalDinosaur";
