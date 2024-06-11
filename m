From: "Christian Friedow" <christian@friedow.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add friedow as a maintainer
Date: Tue, 11 Jun 2024 18:40:36 +0000
Message-ID: <319115.patch.340f6b83f187@nixpkgs.nixlore.dev>
In-Reply-To: <319115@nixpkgs.nixlore.dev>
References: <319115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319115/commits/340f6b83f187e1f8cb4b69b727ec978e23c86a74
X-GitHub-Login: friedow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 0fa0b0cab500..21d60545c441 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -7074,6 +7074,12 @@
     githubId = 46672819;
     name = "Frido Friedemann";
   };
+  friedow = {
+    email = "christian@friedow.com";
+    github = "friedow";
+    githubId = 17351844;
+    name = "Christian Friedow";
+  };
   friedrichaltheide = {
     github = "friedrichaltheide";
     githubId = 11352905;
