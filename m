From: "Andrei Mahalean" <andrei@maha.nz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] maintainer: add mahalel
Date: Mon, 10 Jun 2024 14:02:27 +0000
Message-ID: <318810.patch.c98aeea5447b@nixpkgs.nixlore.dev>
In-Reply-To: <318810@nixpkgs.nixlore.dev>
References: <318810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318810/commits/c98aeea5447b633b4dce245e5c381c598db8ce89
X-GitHub-Login: mahalel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index a4add8d477b2..bbeb63723dbf 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -12512,6 +12512,15 @@
     githubId = 85435692;
     name = "Maxwell Berg";
   };
+  mahalel = {
+    email = "andrei@maha.nz";
+    github = "mahalel";
+    githubId = 12105276;
+    name = "Maha";
+    keys = [{
+      fingerprint = "4BDC EA50 A03B EE12 4B93  A4BC 9693 04C6 F060 A724";
+    }];
+  };
   mahe = {
     email = "matthias.mh.herrmann@gmail.com";
     github = "2chilled";
