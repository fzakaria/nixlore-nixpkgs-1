From: "Ondrej Telka" <me@ondt.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add ondt
Date: Sun, 27 Oct 2024 11:26:33 +0000
Message-ID: <351629.patch.0f1c874bb856@nixpkgs.nixlore.dev>
In-Reply-To: <351629@nixpkgs.nixlore.dev>
References: <351629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351629/commits/0f1c874bb85623f77613f10163491bca7b5b2f65
X-GitHub-Login: ondt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 4d959e70c68c..0c7a7d46a203 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -16035,6 +16035,12 @@
     githubId = 1538622;
     name = "Michael Reilly";
   };
+  ondt = {
+    name = "Ondrej Telka";
+    email = "nix@ondt.dev";
+    github = "ondt";
+    githubId = 20520951;
+  };
   onedragon = {
     name = "YiLong Liu";
     email = "18922251299@163.com";
