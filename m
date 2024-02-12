From: "Philipp Joram" <mail@phijor.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] maintainers: add phijor
Date: Mon, 12 Feb 2024 10:28:24 +0000
Message-ID: <288262.patch.6a98458f0f9f@nixpkgs.nixlore.dev>
In-Reply-To: <288262@nixpkgs.nixlore.dev>
References: <288262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288262/commits/6a98458f0f9f49ba4fdf6b3d37e86f9db536d203
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index f658ced8fd66..44f763ebf8bd 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -14853,6 +14853,12 @@
       fingerprint = "3AC6 F170 F011 33CE 393B  CD94 BE94 8AFD 7E78 73BE";
     }];
   };
+  phijor = {
+    name = "Philipp Joram";
+    email = "nixpkgs@phijor.me";
+    github = "phijor";
+    githubId = 10487782;
+  };
   philandstuff = {
     email = "philip.g.potter@gmail.com";
     github = "philandstuff";
