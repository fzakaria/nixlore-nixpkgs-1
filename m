From: "git@71rd.net" <git@71rd.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainer: add 71rd
Date: Sat, 24 Aug 2024 23:11:06 +0000
Message-ID: <337116.patch.a4522a90a74d@nixpkgs.nixlore.dev>
In-Reply-To: <337116@nixpkgs.nixlore.dev>
References: <337116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337116/commits/a4522a90a74d22d38d088d6b13c4c6f2abd92f4e
X-GitHub-Login: 71rd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 950d650649a0..1027d2928ec2 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -262,6 +262,11 @@
     githubId = 12578560;
     name = "Quinn Bohner";
   };
+  _71rd = {
+    name = "71rd";
+    github = "71rd";
+    githubId = 69214273;
+  };
   _71zenith = {
     email = "71zenith@proton.me";
     github = "71zenith";
