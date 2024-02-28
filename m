From: "Dries De Peuter" <dries@stenic.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add NoUseFreak
Date: Wed, 28 Feb 2024 23:21:26 +0000
Message-ID: <292183.patch.c71452b3a789@nixpkgs.nixlore.dev>
In-Reply-To: <292183@nixpkgs.nixlore.dev>
References: <292183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292183/commits/c71452b3a7895009b1b08d3724c4878b76af9c54
X-GitHub-Login: NoUseFreak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index fae671dc12b7..a2269a4030bb 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -14069,6 +14069,12 @@
     githubId = 2946283;
     name = "Brian Cohen";
   };
+  NoUseFreak = {
+    email = "dries@stenic.io";
+    github = "NoUseFreak";
+    githubId = 879864;
+    name = "Dries De Peuter";
+  };
   nova-madeline = {
     matrix = "@nova:tchncs.de";
     github = "nova-r";
